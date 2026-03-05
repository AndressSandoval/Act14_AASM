import 'package:flutter/material.dart';
import 'paginas/pagina1.dart';

void main() => runApp(const MusicManApp());

class MusicManApp extends StatelessWidget {
  const MusicManApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'Serif', 
      ),
      home: const WelcomeScreen(),
    );
  }
}