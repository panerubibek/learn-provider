import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_learn/counter_provider.dart';
import 'package:provider_learn/full_screen_page1.dart';

/// -----------------------------------------------------------------------------
/// STEP 3 OF PROVIDER: READ AND CHANGE THE STATE
/// -----------------------------------------------------------------------------
///
/// This used to be a StatefulWidget, because it had to hold `_number` and call
/// `setState`. The state now lives in CounterProvider, so this widget has
/// nothing of its own to remember -> it becomes a StatelessWidget.
///
/// That is the big idea: Provider separates STATE (CounterProvider) from the
/// UI (these widgets). The UI just draws whatever the state currently says.
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    /// THREE WAYS TO TOUCH A PROVIDER - learn the difference, it matters:
    ///
    /// 1. context.watch<T>()   -> reads the value AND subscribes. When
    ///    notifyListeners() fires, this widget's build() runs again.
    ///    Use it inside build() when the UI must show the value.
    ///
    /// 2. context.read<T>()    -> reads the value WITHOUT subscribing.
    ///    Use it inside callbacks (onPressed, initState, etc.) where you only
    ///    want to CALL a method. Using watch here would cause needless rebuilds.
    ///
    /// 3. Consumer<T>(...)     -> a widget that rebuilds only its own subtree.
    ///    Same as watch, but with finer control (see full_screen_page2.dart).
    ///
    /// NEVER call context.watch() inside onPressed - Flutter will throw.
    /// NEVER call context.read() where you expect the UI to update by itself.
    ///
    /// (You may also see the older syntax `Provider.of<CounterProvider>(context)`
    /// and `Provider.of<CounterProvider>(context, listen: false)`. They are the
    /// exact same thing as watch and read - watch/read are just nicer to read.)
    final counter = context.read<CounterProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Home Page')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 20),

            // Only THIS little widget needs to rebuild when the number changes,
            // so we wrap just the Text in a Consumer instead of watching from
            // the top of build(). Everything around it is built once and reused.
            Consumer<CounterProvider>(
              builder: (context, counter, child) {
                // You only bring out the child parameter when you have a heavy widget (like an image, a complex layout, or a big video player) sitting inside a Consumer that never changes when the provider data updates. (context, counter, _)
                return Text(
                  counter.number.toString(),
                  style: const TextStyle(fontSize: 30),
                );
              },
            ),

            const SizedBox(height: 20),

            // The buttons only need to CALL methods, never to display the
            // value, so `read` is the correct choice here.
            ElevatedButton(
              onPressed: counter.increment,
              child: const Text('Increment +'),
            ),
            ElevatedButton(
              onPressed: counter.decrement,
              child: const Text('Decrement -'),
            ),
            ElevatedButton(
              onPressed: counter.reset,
              child: const Text('Reset'),
            ),

            // BEFORE: FullScreenPage1(number: _number)  <- prop drilling
            // AFTER : FullScreenPage1()                 <- the page fetches the
            //         value itself from the provider above it in the tree.
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const FullScreenPage1(),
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
