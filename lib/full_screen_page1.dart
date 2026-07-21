import 'package:flutter/material.dart';
import 'package:provider_learn/full_screen_page2.dart';

class FullScreenPage1 extends StatelessWidget {
  const FullScreenPage1({super.key, required this.number});
  final int number;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Full Screen Page'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('This is the full screen page', style: TextStyle(fontSize: 24)),
            const SizedBox(height: 20),
            Text(number.toString(), style: const TextStyle(fontSize: 50)),

            ElevatedButton(child: Text('Go to page 2'),onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => FullScreenPage2(number: number),
                ),
              );
            },)
          ],
        ),
      )
    );
  }
}
