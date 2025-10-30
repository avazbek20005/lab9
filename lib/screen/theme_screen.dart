import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeScreen extends StatefulWidget {
  @override
  State<ThemeScreen> createState() => _ThemeScreenState();
}

class _ThemeScreenState extends State<ThemeScreen> {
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

  Future<void> _toggleTheme(bool value) async {
    final sp = await SharedPreferences.getInstance();
    await sp.setBool('darkMode', value);
    setState(() => _isDark = value);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _isDark ? Colors.black : Colors.white,
      appBar: AppBar(
        title: Text('Dark Mode Toggle'),
        backgroundColor: _isDark ? Colors.grey[900] : Colors.blue,
      ),
      body: Center(
        child: SwitchListTile(
          title: Text(
            'Dark Mode',
            style: TextStyle(color: _isDark ? Colors.white : Colors.black),
          ),
          value: _isDark,
          onChanged: _toggleTheme,
        ),
      ),
    );
  }
}
