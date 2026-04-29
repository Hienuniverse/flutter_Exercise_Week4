import 'package:flutter/material.dart';
import 'list_view_page.dart';
import 'grid_view_page.dart';
import 'shared_prefs_page.dart';
import 'async_page.dart';
import 'isolate_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Week 4 Exercises',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Menu Bài Tập Tuần 4")),
      body: ListView(
        children: [
          _menuItem(context, "Bài 1: List View",  ListViewPage()),
          _menuItem(context, "Bài 2: Grid View",  GridViewPage()),
          _menuItem(context, "Bài 3: Shared Preferences",  SharedPrefsPage()),
          _menuItem(context, "Bài 4: Async Programming",  AsyncPage()),
          _menuItem(context, "Bài 5: Isolate Challenge 1",  IsolatePage()),
        ],
      ),
    );
  }

  Widget _menuItem(BuildContext context, String title, Widget page) {
    return ListTile(
      title: Text(title),
      trailing: const Icon(Icons.arrow_forward),
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => page)),
    );
  }
}