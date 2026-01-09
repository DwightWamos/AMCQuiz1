import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp( // #1 Root Material app: defines app-wide theme and sets the home screen
    title: 'Week 1 - All 8 Widgets',
    theme: ThemeData(primarySwatch: Colors.teal),
    home: const HomeScreen(),
  );
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold( // #2 Basic screen structure: provides app bar, body, and other screen elements
    appBar: AppBar( // #3 Top navigation bar: displays title and can hold actions/menu buttons
        title: const Text('All Widgets')
    ),
    body: Center( // #7 Centers its child: horizontally and vertically aligns content in available space
      child: Container( // #8 Box model widget: adds padding, margins, decoration, and constraints to children
        padding: const EdgeInsets.all(20),
        child: Column( // #6 Vertical layout: arranges children widgets in a vertical column from top to bottom
          children: [
            Row( // #5 Horizontal layout: arranges children widgets in a horizontal row from left to right
              children: [
                const Icon(Icons.star),
                const Text('Flutter'), // #4 Displays text: renders the string 'Flutter' on screen
              ],
            ),
          ],
        ),
      ),
    ),
  );
}