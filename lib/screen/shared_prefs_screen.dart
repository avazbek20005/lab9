import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefsScreen extends StatefulWidget {
  @override
  State<SharedPrefsScreen> createState() => _SharedPrefsScreenState();
}

class _SharedPrefsScreenState extends State<SharedPrefsScreen> {
  final _ctrl = TextEditingController();
  String _saved = '';

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final sp = await SharedPreferences.getInstance();
    setState(() => _saved = sp.getString('username') ?? '');
  }

  Future<void> _save() async {
    final sp = await SharedPreferences.getInstance();
    await sp.setString('username', _ctrl.text);
    _load();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        children: [
          TextField(controller: _ctrl, decoration: InputDecoration(labelText: 'Username')),
          SizedBox(height: 10),
          ElevatedButton(onPressed: _save, child: Text('Save')),
          SizedBox(height: 10),
          Text('Saved: $_saved')
        ],
      ),
    );
  }
}
