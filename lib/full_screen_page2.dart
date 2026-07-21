import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_learn/counter_provider.dart';

/// The page that was two levels away from the state. It is the best example of
/// what Provider buys you: it never had a parent-child relationship with the
/// counter, yet it reads the live value directly.
class FullScreenPage2 extends StatelessWidget {
  const FullScreenPage2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Full Screen Page 2')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'This is the full screen page 2',
              style: TextStyle(fontSize: 24),
            ),
            const SizedBox(height: 20),

            /// CONSUMER vs WATCH
            ///
            /// `context.watch<T>()` rebuilds the ENTIRE build() method of this
            /// widget. `Consumer<T>` rebuilds only what is inside its builder.
            /// On a big page, that difference is real performance.
            ///
            /// The builder gives you three things:
            ///   context - the usual BuildContext
            ///   counter - the CounterProvider instance
            ///   child   - see the optimisation below
            Consumer<CounterProvider>(
              builder: (context, counter, child) {
                return Column(
                  children: [
                    Text(
                      counter.number.toString(),
                      style: const TextStyle(fontSize: 50),
                    ),
                    // `child` is built ONCE, outside the builder, and handed
                    // back on every rebuild. Use it for expensive subtrees that
                    // do not depend on the provider's value.
                    if (child != null) child,
                  ],
                );
              },
              child: const Text('(this label never rebuilds)'),
            ),

            const SizedBox(height: 20),

            /// SELECTOR - the sharpest tool of the three.
            ///
            /// It rebuilds only when the value you SELECT actually changes.
            /// Here we select "is the number even?", so this widget rebuilds
            /// when the counter flips between even and odd - and NOT on every
            /// single increment past that. Great for expensive widgets that
            /// depend on a derived, rarely-changing piece of the state.
            Selector<CounterProvider, bool>(
              selector: (context, counter) => counter.number.isEven,
              builder: (context, isEven, child) {
                return Text(
                  isEven ? 'Even number' : 'Odd number',
                  style: TextStyle(
                    fontSize: 20,
                    color: isEven ? Colors.green : Colors.deepOrange,
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
