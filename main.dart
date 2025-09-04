import 'package:flutter/material.dart';

/*the purpose of this syntax is to import the flutter material design library
widgets and tools for building a material design IU(google design system)

import - is a dart keyword to include external libraries

package:flutter/material.dart = refers to the material design package include
w/ flutter, containing widgets.

This is essential for building Flutter Apps w/ a standard UI

 */

void main(){
  runApp(const MyApp() as Widget);
}

/*
The entry point of thr flutter app

void main() - starting point of any program

runApp() - a flutter function that initialized the app and attached the root widget (My app)
to the screen

const MyApp() - creates an instance the MyApp class, marked as a constant



 */

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override //indicates that the method override the"build" method from Statelesswidget
  Widget build(BuildContext context) {
    return MaterialApp(

    title: "MY Flutter",
    theme: ThemeData(
          primarySwatch: Colors.blue,
),
    home: const MyHomePage(),
    );

  }
}

class MyHomePage extends StatelessWidget {
const MyHomePage({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
    appBar: AppBar(
    title: const Text('Hello Flutter App')
    ),
      body: Center(
        child : Column(
          mainAxisAlignment :  MainAxisAlignment.center,
          children: [
            Image.network(
              'https://i.ytimg.com/vi/7hPKeySpnN8/movieposter.jpg',
              height: 500,
              width: 500,
            ),
            const SizedBox(height: 50),
            const Text(
              'Title: BrightBurn',
              style: TextStyle(fontSize: 40),

            ),
            const SizedBox(height: 20),
            const Text(
              ' Brightburn is a 2019 American superhero horror film[4][5][6] directed by David Yarovesky, written by Brian and Mark Gunn, and '
                  'produced by James Gunn and Kenneth Huang, starring Elizabeth Banks, David Denman, Jackson A. Dunn, Matt Jones and Meredith Hagner. T'
                  'he plot follows Brandon Breyer, a young boy of extraterrestrial origin reared on Earth who discovers he has superpowers,'
                  ' using them with dark intentions. The film was financed by The H Collective, who produced with Troll Court Entertainment. ',
               style: TextStyle(fontSize: 30),

            ),
          ],
        ),
      ),
    );
  }
}






/*
define as a root widget  or main container

class MyApp - declares a custom class that extends StatelessWidget

StatelessWidget - flutter base class for widget that don't change state (static UI)

const MyApp({super.key}); - contructor. w/ super.key passing an optional "key"
parameter to the parent  StatelessWidget
keys are use to identify the widgets uniquely.
const - ensure that constructor creates a immutable instance.

==================================================

widget build(BuildContext context) - provide contextual information about widgets
position in the widget tree

MaterialApp - flutter widget that sets up the apps core structure, include
navigation, theme, home screen

title: 'Hello Flutter', - sets the app title, visible on the devices task switcher

theme: ThemeData(primarySwatch: Color.blue), - defines the apps visual theme
w/ color blue as primary color

home: const MyHomepage(), - sts the home screen to an instance of a widget
 */

















