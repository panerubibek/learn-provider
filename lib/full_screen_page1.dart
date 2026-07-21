import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_learn/counter_provider.dart';
import 'package:provider_learn/full_screen_page2.dart';

/// This page used to require `FullScreenPage1({required this.number})`, even
/// though it did nothing with the number except pass it further down to page 2.
/// That is the classic symptom of prop drilling: a widget carrying data it does
/// not really own, just to deliver it to a child.
///
/// With Provider the constructor is empty. The page reaches UP the widget tree
/// and grabs the counter itself.
class FullScreenPage1 extends StatelessWidget {
  const FullScreenPage1({super.key});

  @override
  Widget build(BuildContext context) {
    // Here we use `watch` because this whole page's build depends on the value.
    // Change the number on the home page, come back, and it is already correct -
    // there is only ONE number in the app, not a copy per page.
    final counter = context.watch<CounterProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Full Screen Page')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'This is the full screen page',
              style: TextStyle(fontSize: 24),
            ),
            const SizedBox(height: 20),

            Text(
              counter.number.toString(),
              style: const TextStyle(fontSize: 50),
            ),

            const SizedBox(height: 20),

            // Proof that state is shared: press this here, then go back to the
            // home page. The home page already shows the new value - no
            // callbacks, no `Navigator.pop(result)`, no setState anywhere.
            ElevatedButton(
              // `context.read` inside a callback - see homepage.dart for why.
              onPressed: () => context.read<CounterProvider>().increment(),
              child: const Text('Increment from this page +'),
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    // Nothing to pass down anymore.
                    builder: (context) => const FullScreenPage2(),
                  ),
                );
              },
              child: const Text('Go to page 2'),
            ),
          ],
        ),
      ),
    );
  }
}
