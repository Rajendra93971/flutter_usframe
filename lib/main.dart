import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'screens/home_screen.dart';
import 'screens/connecting_screen.dart';
import 'screens/meeting_screen.dart';

void main() {
  runApp(const UsFrameApp());
}

class UsFrameApp extends StatelessWidget {
  const UsFrameApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'UsFrame',
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/home': (context) => const HomeScreen(),
        '/connecting': (context) => const ConnectingScreen(),
        '/meeting': (context) => const MeetingScreen(),
      },
    );
  }
}
