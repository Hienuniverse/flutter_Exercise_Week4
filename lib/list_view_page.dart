import 'package:flutter/material.dart';

class ListViewPage extends StatelessWidget {
  final List<String> contacts = List.generate(20, (index) => "Contact ${index + 1}");

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Contacts List")),
      body: ListView.builder(
        itemCount: contacts.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: CircleAvatar(
              child: Icon(Icons.person), // Placeholder avatar 
            ),
            title: Text(contacts[index]),
          );
        },
      ),
    );
  }
}