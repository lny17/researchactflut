import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'List Cycle Example',
      home: const CycleListPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class CycleListPage extends StatefulWidget {
  const CycleListPage({super.key});

  @override
  State<CycleListPage> createState() => _CycleListPageState();
}

class _CycleListPageState extends State<CycleListPage> {

  final List<String> cycles = [
    'Morning Routine',
    'Workout Plan',
    'Study Time',
    'Sleep Schedule'
  ];


  void handleItemTap(String name) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('You selected: $name')),
    );
  }


  void handleDelete(int index) {
    setState(() {
      cycles.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('List Cycle')),
      body: ListView.builder(
        itemCount: cycles.length,
        itemBuilder: (context, index) {
          return CycleItem(
            title: cycles[index],
            onTap: () => handleItemTap(cycles[index]),
            onDelete: () => handleDelete(index),
          );
        },
      ),
    );
  }
}


class CycleItem extends StatelessWidget {
  final String title;
  final VoidCallback onTap;     
  final VoidCallback onDelete;  

  const CycleItem({
    super.key,
    required this.title,
    required this.onTap,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        title: Text(title),
        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Colors.red),
          onPressed: onDelete,
        ),
        onTap: onTap,
      ),
    );
  }
}