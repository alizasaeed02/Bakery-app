import 'package:flutter/material.dart';

import 'OrderSummaryPage.dart'; // Import your OrderSummaryPage
import 'bakeryitem.dart';



class BakeryPage extends StatefulWidget {
  @override
  State<BakeryPage> createState() => _BakeryPageState();
}

class _BakeryPageState extends State<BakeryPage> {
  List<BakeryItem> bakeryItems = [
    BakeryItem(name: 'Item 1', price: 5.99, image: 'images/itme1.jpg'),
    BakeryItem(name: 'Item 2', price: 3.99, image: 'images/item2.jpeg'),
    BakeryItem(name: 'Item 3', price: 4.49, image: 'images/item3.jpeg'),
  ];

  List<BakeryItem> selectedItems = [];

  void _handleOrderButtonPressed() {
    double totalPrice = 0.0;
    for (var item in selectedItems) {
      totalPrice += item.price;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => OrderSummaryPage(
          orderItems: selectedItems,
          totalPrice: totalPrice.toStringAsFixed(2),
        ),
      ),
    );
  }

  void _handleSelectButtonPressed(int index) {
    setState(() {
      bakeryItems[index].isSelected = !bakeryItems[index].isSelected;

      if (bakeryItems[index].isSelected) {
        selectedItems.add(bakeryItems[index]);
      } else {
        selectedItems.remove(bakeryItems[index]);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.tealAccent,
      appBar: AppBar(
        backgroundColor: Colors.teal,
        title: Center(child: Text('Fresh Bakers')),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Image.asset(
              'images/logo.jpg',
              height: 300,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Center(
                child: Text(
                  'Welcome to Fresh Bakers!',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                'At Fresh Bakers, we offer a wide range of delicious bakery items. Explore our new items below:',
                style: TextStyle(fontSize: 16),
              ),
            ),
            Container(
              padding: EdgeInsets.all(16),
              child: Column(
                children: List.generate(bakeryItems.length, (index) {
                  final item = bakeryItems[index];
                  return Column(
                    children: [
                      _buildBakeryItem(item),
                    ],
                  );
                }),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            ElevatedButton(
              onPressed: _handleOrderButtonPressed,
              child: Text('ORDER (${selectedItems.length})'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBakeryItem(BakeryItem item) {
    return Column(
      children: [
        ListTile(
          title: Text(item.name),
          subtitle: Text('\$${item.price.toStringAsFixed(2)}'),
          leading: Image.asset(
            item.image,
            width: 80,
            height: 80,
            fit: BoxFit.cover,
          ),
        ),
        ElevatedButton(
          onPressed: () {
            _handleSelectButtonPressed(bakeryItems.indexOf(item));
          },
          child: Text(item.isSelected ? 'DESELECT' : 'SELECT'),
        ),
      ],
    );
  }
}
