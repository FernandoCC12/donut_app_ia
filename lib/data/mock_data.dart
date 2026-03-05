import 'package:flutter/material.dart';
import '../models/food_item.dart';
import '../models/ingredient.dart';

List<String> get categories => [
      'Donuts',
      'Burger',
      'Smoothie',
      'PanCake',
      'Pizza',
    ];

IconData getIconForCategory(String category) {
  switch (category) {
    case 'Donuts':
      return Icons.donut_large;
    case 'Burger':
      return Icons.lunch_dining;
    case 'Smoothie':
      return Icons.local_drink;
    case 'PanCake':
      return Icons.breakfast_dining;
    case 'Pizza':
      return Icons.local_pizza;
    default:
      return Icons.fastfood;
  }
}

List<FoodItem> getMockData(String category) {
  List<Ingredient> defaultIngredients = [
    Ingredient(name: 'Sugar', value: '8 Gram', percentage: '2%'),
    Ingredient(name: 'Salt', value: '8 Gram', percentage: '.3%'),
    Ingredient(name: 'Fat', value: '8 Gram', percentage: '12%'),
    Ingredient(name: 'Energy', value: '140 Kcal', percentage: '40%'),
  ];
  
  String defaultDesc = "The Sweet And Subtle Salty Combo Of Chocolate Meets Caramel. Introduce The Caramel Duo To Your Mouth!";

  if (category == 'Donuts') {
    return [
      FoodItem(
        id: '1',
        name: 'Nuts Caramel',
        brand: "Dunkin's",
        price: 36.0,
        imageUrl: 'https://images.unsplash.com/photo-1551024601-bec78aea704b?auto=format&fit=crop&q=80&w=200&h=200',
        category: 'Donuts',
        backgroundColor: const Color(0xFFF1F9FA), // subtle light cyan
        description: defaultDesc,
        ingredients: defaultIngredients,
      ),
      FoodItem(
        id: '2',
        name: 'Red Velvet',
        brand: "Dunkin's",
        price: 45.0,
        imageUrl: 'https://images.unsplash.com/photo-1551024506-0bccd828d307?auto=format&fit=crop&q=80&w=200&h=200',
        category: 'Donuts',
        backgroundColor: const Color(0xFFFFF2F4), // subtle light pink
        description: defaultDesc,
        ingredients: defaultIngredients,
      ),
      FoodItem(
        id: '3',
        name: 'Strawberry',
        brand: "Dunkin's",
        price: 84.0,
        imageUrl: 'https://images.unsplash.com/photo-1551024601-bec78aea704b?auto=format&fit=crop&q=80&w=200&h=200',
        category: 'Donuts',
        backgroundColor: const Color(0xFFFDF0FC), // subtle light purple
        description: defaultDesc,
        ingredients: defaultIngredients,
      ),
      FoodItem(
        id: '4',
        name: 'Choco Tap',
        brand: "Dunkin's",
        price: 95.0,
        imageUrl: 'https://images.unsplash.com/photo-1551024506-0bccd828d307?auto=format&fit=crop&q=80&w=200&h=200',
        category: 'Donuts',
        backgroundColor: const Color(0xFFFFF5EE), // subtle light orange/brown
        description: defaultDesc,
        ingredients: defaultIngredients,
      ),
    ];
  } else if (category == 'Burger') {
    return [
      FoodItem(
        id: '5',
        name: 'Cheese Burger',
        brand: "Mac's",
        price: 50.0,
        imageUrl: 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?auto=format&fit=crop&q=80&w=200&h=200',
        category: 'Burger',
        backgroundColor: Colors.orange.shade50,
        description: "Delicious cheese burger with fresh lettuce and tomato.",
        ingredients: defaultIngredients,
      ),
      FoodItem(
        id: '9',
        name: 'Double Patty',
        brand: "Mac's",
        price: 75.0,
        imageUrl: 'https://images.unsplash.com/photo-1586190848861-99aa4a171e90?auto=format&fit=crop&q=80&w=200&h=200',
        category: 'Burger',
        backgroundColor: Colors.red.shade50,
        description: "Double beef patty with melted cheese and crispy bacon.",
        ingredients: defaultIngredients,
      ),
    ];
  } else if (category == 'Smoothie') {
    return [
      FoodItem(
        id: '6',
        name: 'Strawberry Mix',
        brand: "Fresh",
        price: 25.0,
        imageUrl: 'https://images.unsplash.com/photo-1505252585461-04db1eb84625?auto=format&fit=crop&q=80&w=200&h=200',
        category: 'Smoothie',
        backgroundColor: Colors.red.shade50,
        description: "Fresh strawberry mix with a punch of lime.",
        ingredients: defaultIngredients,
      ),
      FoodItem(
        id: '10',
        name: 'Mango Tango',
        brand: "Fresh",
        price: 30.0,
        imageUrl: 'https://images.unsplash.com/photo-1546820252-875fec98cebd?auto=format&fit=crop&q=80&w=200&h=200',
        category: 'Smoothie',
        backgroundColor: Colors.orange.shade50,
        description: "Tropical mango smoothie blended with passion fruit.",
        ingredients: defaultIngredients,
      ),
    ];
  } else if (category == 'PanCake') {
    return [
      FoodItem(
        id: '7',
        name: 'Honey Stack',
        brand: "Morning",
        price: 40.0,
        imageUrl: 'https://images.unsplash.com/photo-1528207776546-384cb1119b76?auto=format&fit=crop&q=80&w=200&h=200',
        category: 'PanCake',
        backgroundColor: Colors.yellow.shade50,
        description: "Honey stack of pancakes, soft and warm.",
        ingredients: defaultIngredients,
      ),
      FoodItem(
        id: '11',
        name: 'Berry Delight',
        brand: "Morning",
        price: 45.0,
        imageUrl: 'https://images.unsplash.com/photo-1554520735-0a6b8b6ce8b7?auto=format&fit=crop&q=80&w=200&h=200',
        category: 'PanCake',
        backgroundColor: Colors.purple.shade50,
        description: "Fluffy pancakes topped with fresh mixed berries and syrup.",
        ingredients: defaultIngredients,
      ),
    ];
  } else {
    return [
      FoodItem(
        id: '8',
        name: 'Pepperoni Pizza',
        brand: "Dom's",
        price: 120.0,
        imageUrl: 'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?auto=format&fit=crop&q=80&w=200&h=200',
        category: 'Pizza',
        backgroundColor: Colors.orange.shade50,
        description: "Hot pepperoni pizza straight from oven.",
        ingredients: defaultIngredients,
      ),
      FoodItem(
        id: '12',
        name: 'Veggie Supreme',
        brand: "Dom's",
        price: 110.0,
        imageUrl: 'https://images.unsplash.com/photo-1574071318508-1cdbab80d002?auto=format&fit=crop&q=80&w=200&h=200',
        category: 'Pizza',
        backgroundColor: Colors.green.shade50,
        description: "Loaded with fresh vegetables and mozzarella cheese.",
        ingredients: defaultIngredients,
      ),
    ];
  }
}
