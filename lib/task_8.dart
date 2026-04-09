
import 'package:flutter/material.dart';

class ListViewPage extends StatelessWidget {
  final List<String> names = [
    'Rahul',
    'Amit',
    'Priya',
    'Neha',
    'Vikas',
    'Anjali',
    'Rohan',
    'Sneha',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('ListView Example')),
      body: ListView.builder(
        itemCount: names.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(names[index]),
            onTap: () {
              print('${names[index]} tapped');
            },
          );
        },
      ),
    );
  }
}