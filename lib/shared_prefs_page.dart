import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefsPage extends StatefulWidget {
  @override
  _SharedPrefsPageState createState() => _SharedPrefsPageState();
}

class _SharedPrefsPageState extends State<SharedPrefsPage> {
  final TextEditingController _nameController = TextEditingController();
  String _displayName = "No data available"; 

  Future<void> _saveData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('username', _nameController.text);
    await prefs.setString('timestamp', DateTime.now().toString()); 
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Saved!")));
  }

  Future<void> _showData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _displayName = prefs.getString('username') ?? "No data available";
    });
  }

  Future<void> _clearData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear(); // Nút Clear [cite: 33]
    _showData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Shared Preferences")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(controller: _nameController, decoration: InputDecoration(labelText: "Enter Name")), 
            Row(
              children: [
                ElevatedButton(onPressed: _saveData, child: Text("Save Name")), 
                ElevatedButton(onPressed: _showData, child: Text("Show Name")), 
                ElevatedButton(onPressed: _clearData, child: Text("Clear")),
              ],
            ),
            Text("Result: $_displayName"),
          ],
        ),
      ),
    );
  }
}