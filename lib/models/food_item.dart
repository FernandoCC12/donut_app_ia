import 'package:flutter/material.dart';
import 'ingredient.dart';

class FoodItem {
  final String id;
  final String name;
  final String brand;
  final double price;
  final String imageUrl;
  final String category;
  final Color backgroundColor;
  final String description;
  final List<Ingredient> ingredients;

  FoodItem({
    required this.id,
    required this.name,
    required this.brand,
    required this.price,
    required this.imageUrl,
    required this.category,
    required this.backgroundColor,
    required this.description,
    required this.ingredients,
  });
}
