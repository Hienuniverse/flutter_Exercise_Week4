import 'package:flutter/material.dart';

class AsyncPage extends StatefulWidget {
  @override
  _AsyncPageState createState() => _AsyncPageState();
}

class _AsyncPageState extends State<AsyncPage> {
  String _status = "Loading user..."; // [cite: 39]

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() async {
    await Future.delayed(Duration(seconds: 3)); // Đợi 3 giây [cite: 40]
    setState(() {
      _status = "User loaded successfully!"; // [cite: 41]
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Text(_status, style: TextStyle(fontSize: 24))),
    );
  }
}