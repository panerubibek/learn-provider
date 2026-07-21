import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_learn/homepage.dart';
import 'package:provider_learn/user_provider.dart';

void main() {
  runApp(
    // Put the provider above the app so any screen below can use it.
    ChangeNotifierProvider(
      create: (_) => UserProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Provider Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomePage(),
    );
  }
}
