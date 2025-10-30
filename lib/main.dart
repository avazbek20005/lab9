import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'screens/login_screen.dart';
import 'screens/counter_screen.dart';
import 'screens/theme_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _isDark = false;

  @override
  void initState() {
    super.initState();
    _loadTheme();
  }

  Future<void> _loadTheme() async {
    final sp = await SharedPreferences.getInstance();
    setState(() => _isDark = sp.getBool('darkMode') ?? false);
  }

  ThemeData get _light => ThemeData.light(useMaterial3: true);
  ThemeData get _dark => ThemeData.dark(useMaterial3: true);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: _isDark ? _dark : _light,
      home: HomePage(),
      routes: {
        '/login': (_) => LoginScreen(),
        '/counter': (_) => CounterScreen(),
        '/theme': (_) => ThemeScreen(),
      },
    );
  }
}

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final btnStyle = ElevatedButton.styleFrom(minimumSize: Size(180, 45));

    return Scaffold(
      appBar: AppBar(title: Text('Lecture 9 — Persistence Tasks')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              style: btnStyle,
              onPressed: () => Navigator.pushNamed(context, '/login'),
              child: Text('Login Persistence'),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              style: btnStyle,
              onPressed: () => Navigator.pushNamed(context, '/counter'),
              child: Text('Counter Persistence'),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              style: btnStyle,
              onPressed: () => Navigator.pushNamed(context, '/theme'),
              child: Text('Dark Mode Toggle'),
            ),
          ],
        ),
      ),
    );
  }
}
