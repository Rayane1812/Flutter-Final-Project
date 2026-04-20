import 'package:flutter/material.dart';
import 'screens/films_screen.dart';
import 'screens/planets_screen.dart';
import 'screens/characters_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Star Wars App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: Color(0xFFFFE81F),
        scaffoldBackgroundColor: Color(0xFF0D0D0D),
        appBarTheme: AppBarTheme(
          backgroundColor: Color(0xFF1A1A2E),
          foregroundColor: Color(0xFFFFE81F),
        ),
        tabBarTheme: TabBarThemeData(
          labelColor: Color(0xFFFFE81F),
          unselectedLabelColor: Colors.white54,
          indicatorColor: Color(0xFFFFE81F),
        ),
      ),
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text('Star Wars Encyclopedia'),
          bottom: TabBar(
            tabs: [
              Tab(icon: Icon(Icons.movie), text: 'Films'),
              Tab(icon: Icon(Icons.public), text: 'Planètes'),
              Tab(icon: Icon(Icons.person), text: 'Personnages'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            FilmsScreen(),
            PlanetsScreen(),
            CharactersScreen(),
          ],
        ),
      ),
    );
  }
}