import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_learn/counter_provider.dart';
import 'package:provider_learn/homepage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    /// -----------------------------------------------------------------------
    /// STEP 2 OF PROVIDER: EXPOSE THE MODEL TO THE WIDGET TREE
    /// -----------------------------------------------------------------------
    ///
    /// `ChangeNotifierProvider` creates our CounterProvider and inserts it into
    /// the widget tree ABOVE MaterialApp. Anything below this point in the tree
    /// can now ask for it - including pages opened later with Navigator.push,
    /// because those pages are also built inside MaterialApp.
    ///
    /// RULE OF THUMB: put the provider at the LOWEST point in the tree that
    /// still covers every widget which needs the data. Here every screen needs
    /// the counter, so we put it at the very top.
    ///
    /// Why `create:` and not `value:`?
    ///   - `create:` -> the provider OWNS the object. It builds it lazily (only
    ///     when someone first reads it) and automatically calls `dispose()` on
    ///     it when the provider is removed from the tree. This is what you want
    ///     99% of the time.
    ///   - `.value` -> used when the object already exists elsewhere and
    ///     somebody else is responsible for disposing it.
    /// Provider won't actually call CounterProvider() the exact millisecond your app starts—it waits until the widget tree actually needs it for the first time. This speeds up app startup times and saves memory.
    /// Think of create parameter as telling Provider: "Hey, when you need an instance of CounterProvider, run this function to create it."
    return ChangeNotifierProvider(
      create: (context) => CounterProvider(),
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(primarySwatch: Colors.blue),
        home: const HomePage(),
      ),
    );
  }
}
