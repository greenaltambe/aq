import 'package:anime_quotes/screens/quotes_screen.dart';
import 'package:anime_quotes/screens/start_screen.dart';
import 'package:flutter/material.dart';

class QuoteApp extends StatefulWidget {
  const QuoteApp({super.key});

  @override
  State<QuoteApp> createState() {
    return _QuoteAppState();
  }
}

class _QuoteAppState extends State<QuoteApp> {
  var activeScreen = 'start-screen';

  void switchScreen() {
    setState(() {
      activeScreen = 'quote-screen';
    });
  }

  @override
  Widget build(BuildContext context) {
    Widget screenWidget = StartScreen(switchScreen: switchScreen);

    if (activeScreen == 'quote-screen') {
      screenWidget = const QuotesScreen();
    }
    return MaterialApp(
      home: Scaffold(
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                const Color.fromARGB(255, 3, 36, 63),
                const Color.fromARGB(255, 32, 32, 143),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Center(child: screenWidget),
        ),
      ),
    );
  }
}
