import 'package:flutter/material.dart';
import 'package:provider_learn/full_screen_page1.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _number = 0;

  void increment() {
    setState(() {
      _number++;
    });
  }

  void decrement() {
    setState(() {
      _number--;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: 20),
            Text(_number.toString(), style: TextStyle(fontSize: 30)),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: increment,
              child: const Text('Increment +'),
            ),
            ElevatedButton(
              onPressed: decrement,
              child: const Text('Decrement -'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => FullScreenPage1(number: _number),
                  ),
                );
              },
              child: const Text('Go to next page1'),
            ),
          ],
        ),
      ),
    );
  }
}
