import 'package:flutter/material.dart';

/// ---------------------------------------------------------------------------
/// STEP 1 OF PROVIDER: THE MODEL (the "single source of truth")
/// ---------------------------------------------------------------------------
///
/// Before Provider, `_number` lived inside `_HomePageState`. That caused a
/// problem: any other page that needed the number had to receive it through the
/// constructor (HomePage -> FullScreenPage1 -> FullScreenPage2). That is called
/// "prop drilling", and it gets painful as the app grows.
///
/// The fix is to move the state OUT of the widget tree and into a plain Dart
/// class. This class knows nothing about widgets, buttons, or screens - it only
/// knows about data and the rules for changing that data.
///
/// `ChangeNotifier` (from Flutter itself, not from the provider package) gives
/// us one superpower: `notifyListeners()`. Calling it broadcasts "hey, I
/// changed!" to everyone who is listening.
class CounterProvider extends ChangeNotifier {
  // The state is PRIVATE (leading underscore) so that no widget can do
  // `counter._number = 999` and mutate it behind our back.
  int _number = 0;

  // A public read-only "getter" is how the outside world reads the value.
  // Widgets can read it, but they cannot assign to it.
  int get number => _number;

  /// Mutating methods are the ONLY way to change the state.
  /// Notice the pattern in every one of them:
  ///   1. change the data
  ///   2. call notifyListeners()
  /// If you forget step 2, the data changes but the UI never rebuilds - this is
  /// the #1 beginner bug with Provider.
  void increment() {
    _number++;
    notifyListeners(); // tells every listening widget to rebuild
  }

  void decrement() {
    _number--;
    notifyListeners();
  }

  void reset() {
    _number = 0;
    notifyListeners();
  }
}
