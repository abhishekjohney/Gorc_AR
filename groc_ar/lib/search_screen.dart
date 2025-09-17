import 'package:flutter/material.dart';

class SearchScreen extends StatelessWidget {
  final List<String> items = [
    'Milk',
    'Semi Skimmed Milk',
    'Skimmed Milk',
    'Whole Milk',
    'Long Life Milk',
    'Oat Milk',
    'Almond Milk',
    'Coconut Milk',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: TextField(
          decoration: InputDecoration(
            hintText: 'Search',
            border: InputBorder.none,
            prefixIcon: Icon(Icons.search),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {},
            child: Text('Done', style: TextStyle(color: Colors.blue)),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: Icon(Icons.local_drink, color: Colors.blue),
            title: Text(items[index]),
            trailing: IconButton(
              icon: Icon(Icons.add, color: Colors.blue),
              onPressed: () {},
            ),
          );
        },
      ),
    );
  }
}
