import 'package:flutter/material.dart';
import 'screen/home_screen.dart';
import 'screen/register_screen.dart';
import 'screen/about_screen.dart';

void main() {
  runApp(const MigracionRDApp());
}

class MigracionRDApp extends StatelessWidget {
  const MigracionRDApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Migración RD - A2345',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.grey[100],
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(),
        '/register': (context) => const RegisterScreen(),
        '/about': (context) => const AboutScreen(),
      },
    );
  }
}
