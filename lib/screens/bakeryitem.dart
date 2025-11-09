import 'package:flutter/material.dart';

class BakeryItem {
  final String name;
  final double price;
  final String image;
  bool isSelected;

  BakeryItem({
    required this.name,
    required this.price,
    required this.image,
    this.isSelected = false,
  });
}
