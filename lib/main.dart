import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const UrlShortenerApp());
}

class UrlShortenerApp extends StatelessWidget {
  const UrlShortenerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "URL Shortener",
      theme: ThemeData(
        colorSchemeSeed: Colors.blue,
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}
//http://localhost:8080/api/url