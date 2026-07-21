import 'package:flutter/material.dart';

class FullScreenPage2 extends StatelessWidget {
  const FullScreenPage2({super.key, required this.number});
final int number;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Full Screen Page 2'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('This is the full screen page 2', style: TextStyle(fontSize: 24)),
            const SizedBox(height: 20),
            Text(number.toString(), style: const TextStyle(fontSize: 50)),
          ],
        ),
      )
    );
  }
}