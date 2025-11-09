import 'package:flutter/material.dart';

class BakeryItem extends StatelessWidget {
  final String name;
  final String price;
  final String image;

  BakeryItem({
    required this.name,
    required this.price,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      child: Column(
        children: [
          Image.asset(
            image,
            height: 150,
            width: 150, // Square box
            fit: BoxFit.cover,
          ),
          ListTile(
            title: Text(
              name,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            subtitle: Text(
              'Price: $price',
              style: TextStyle(
                fontSize: 16,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
