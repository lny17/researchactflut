import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'List Cycle Demo',
      home: ListCyclePage(),
    );
  }
}

class ListCyclePage extends StatefulWidget {
  @override
  _ListCyclePageState createState() => _ListCyclePageState();
}

class _ListCyclePageState extends State<ListCyclePage> {
  final List<String> items = ['Apple', 'Banana', 'Cherry', 'Date'];
  int currentIndex = 0;

  void _goNext() {
    setState(() {
      currentIndex = (currentIndex + 1) % items.length;
    });
  }

  void _goPrevious() {
    setState(() {
      currentIndex = (currentIndex - 1 + items.length) % items.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('List Cycle')),
      body: Center(
        child: CardItem(
          title: items[currentIndex],
          onNext: _goNext,
          onPrevious: _goPrevious,
        ),
      ),
    );
  }
}


class CardItem extends StatelessWidget {
  final String title;
  final VoidCallback onNext;
  final VoidCallback onPrevious;

  const CardItem({
    required this.title,
    required this.onNext,
    required this.onPrevious,
    Key? key
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(title, style: TextStyle(fontSize: 32)),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: onPrevious,
              child: Text('Previous'),
            ),
            SizedBox(width: 16),
            ElevatedButton(
              onPressed: onNext,
              child: Text('Next'),
            ),
          ],
        ),
      ],
    );
  }
}