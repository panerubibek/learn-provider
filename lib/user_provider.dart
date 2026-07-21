import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

/// One user coming from the free API.
class User {
  final String name;
  final String email;
  final String city;

  User({required this.name, required this.email, required this.city});

  // Builds a User out of one JSON map from the API.
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      name: json['name'] as String,
      email: json['email'] as String,
      city: json['address']['city'] as String,
    );
  }
}

/// The "brain" of the screen. It holds the data + the loading flag,
/// and tells the UI to rebuild by calling notifyListeners().
class UserProvider extends ChangeNotifier {
  List<User> _users = [];
  bool _isLoading = false;
  String? _error;

  // Read-only getters used by the UI.
  List<User> get users => _users;
  bool get isLoading => _isLoading;
  String? get error => _error;

  /// Called when the button is pressed.
  Future<void> fetchUsers() async {
    // 1. Show the loading widget.
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // 2. Call the free API (JSONPlaceholder - no API key needed).
      final response = await http.get(
        Uri.parse('https://jsonplaceholder.typicode.com/users'),
      );

      if (response.statusCode == 200) {
        // 3. Turn the JSON list into a list of User objects.
        final List<dynamic> data = jsonDecode(response.body);
        _users = data.map((json) => User.fromJson(json)).toList();
      } else {
        _error = 'Server error: ${response.statusCode}';
      }
    } catch (e) {
      _error = 'Something went wrong: $e';
    }

    // 4. Hide the loading widget and show the result.
    _isLoading = false;
    notifyListeners();
  }
}
