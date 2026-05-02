import 'package:flutter/material.dart';

class CounterScreenProvider extends ChangeNotifier {
  int counter = 20;

  void incrementCounter() {
    counter++;
    notifyListeners();
  }
}
