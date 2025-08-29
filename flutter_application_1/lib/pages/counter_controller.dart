import 'package:flutter/material.dart';

class CounterController extends ChangeNotifier {
  int _counter = 0;
  Color _counterColor = Colors.blue;

  int get counter => _counter;
  String get message {
    if (_counter == 0) {
      return 'Contador zerado';
    } else if (_counter > 0) {
      return 'Contador positivo $_counter';
    } else {
      return 'Contador negativo $_counter';
    }
  }

  Color get counterColor => _counterColor;

  void increment() {
    _counter++;
    _counterColor = Colors.green;
    notifyListeners();
  }

  void decrement() {
    _counter--;
    _counterColor = Colors.red;
    notifyListeners();
  }

  void reset() {
    _counter = 0;
    _counterColor = Colors.blue;
    notifyListeners();
  }
}
