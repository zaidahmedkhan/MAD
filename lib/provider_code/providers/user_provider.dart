import 'package:flutter/material.dart';

class UserProvider extends ChangeNotifier {
  int counter = 20;

  String name = "";

  void incrementCounter() {
    counter++;
    notifyListeners();
  }

  void changeName(String newName) {
    name = newName;
    notifyListeners();
  }
}
