import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CounterScreen extends StatefulWidget {
  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  int _count = 0;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final sp = await SharedPreferences.getInstance();
    setState(() => _count = sp.getInt('counter') ?? 0);
  }

  Future<void> _inc() async {
    final sp = await SharedPreferences.getInstance();
    _count++;
    await sp.setInt('counter', _count);
    setState(() {});
  }

  Future<void> _dec() async {
    final sp = await SharedPreferences.getInstance();
    _count--;
    await sp.setInt('counter', _count);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('Count: $_count', style: TextStyle(fontSize: 24)),
          Row(
