import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  final List<Map<String, dynamic>> fruits = [
    {'name': 'Apple', 'price': 25},
    {'name': 'Banana', 'price': 10},
    {'name': 'Mango', 'price': 30},
    {'name': 'Orange', 'price': 20},
  ];

  void showSelectedSnackBar(BuildContext context, String name, int price) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('You selected $name - ₱$price'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void addToCart(BuildContext context, String name) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$name added to your cart!'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Fruit Shop')),
        body: ListView.builder(
          itemCount: fruits.length,
          itemBuilder: (context, index) {
            final fruit = fruits[index];
            return FruitItem(
              name: fruit['name'],
              price: fruit['price'],
              onSelected: showSelectedSnackBar, 
              onAddToCart: addToCart,           
            );
          },
        ),
      ),
    );
  }
}

class FruitItem extends StatelessWidget {
  final String name;
  final int price;
  final Function(BuildContext, String, int) onSelected;
  final Function(BuildContext, String) onAddToCart;

  const FruitItem({
    super.key,
    required this.name,
    required this.price,
    required this.onSelected,
    required this.onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(8),
      child: ListTile(
        leading: const Icon(Icons.local_grocery_store, color: Colors.green),
        title: Text(name),
        subtitle: Text('₱$price'),
        onTap: () => onSelected(context, name, price), 
        trailing: ElevatedButton(
          onPressed: () => onAddToCart(context, name), 
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.green,
            foregroundColor: Colors.white,
          ),
          child: const Text('Add to Cart'),
        ),
      ),
    );
  }
}
