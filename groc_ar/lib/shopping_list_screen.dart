import 'package:flutter/material.dart';
import 'search_screen.dart';
import 'map_screen.dart';


class ShoppingListScreen extends StatefulWidget {
  @override
  State<ShoppingListScreen> createState() => _ShoppingListScreenState();
}

class _ShoppingListScreenState extends State<ShoppingListScreen> {
  List<String> basket = [];

  void _navigateToSearch() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => SearchScreen()),
    );
    if (result != null && result is String) {
      setState(() {
        basket.add(result);
      });
    }
  }

  void _navigateToMap() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => MapScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: Text('Shopping list', style: TextStyle(color: Colors.black)),
        centerTitle: false,
      ),
      body: Column(
        children: [
          SizedBox(height: 32),
          GestureDetector(
            onTap: _navigateToSearch,
            child: Column(
              children: [
                CircleAvatar(
                  radius: 32,
                  backgroundColor: Colors.blue.shade50,
                  child: Icon(Icons.add, size: 40, color: Colors.blue),
                ),
                SizedBox(height: 12),
                Text('Add or search for an item', style: TextStyle(fontSize: 16, color: Colors.grey)),
              ],
            ),
          ),
          Expanded(
            child: basket.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.shopping_basket, size: 80, color: Colors.grey.shade400),
                        SizedBox(height: 16),
                        Text("Let's build your basket", style: TextStyle(fontSize: 18, color: Colors.grey.shade600)),
                      ],
                    ),
                  )
                : ListView.builder(
                    itemCount: basket.length,
                    itemBuilder: (context, index) {
                      return ListTile(
                        leading: Icon(Icons.check_circle, color: Colors.green),
                        title: Text(basket[index]),
                        trailing: IconButton(
                          icon: Icon(Icons.delete, color: Colors.red),
                          onPressed: () {
                            setState(() {
                              basket.removeAt(index);
                            });
                          },
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextButton.icon(
              onPressed: _navigateToMap,
              icon: Icon(Icons.map, color: Colors.blue),
              label: Text('Map', style: TextStyle(color: Colors.blue)),
            ),
            TextButton.icon(
              onPressed: _navigateToSearch,
              icon: Icon(Icons.add, color: Colors.blue),
              label: Text('Add item', style: TextStyle(color: Colors.blue)),
            ),
          ],
        ),
      ),
    );
  }
}
