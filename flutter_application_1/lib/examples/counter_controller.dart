
import 'package:flutter/material.dart';

class CounterController extends ChangeNotifier{

  int _couter = 0;
  String _message = 'Toque os botões para alterar o contador';
  Color _counterColor = Colors.blue;



  //getters para acessar os valores
  int get counter => _couter;
  String get message {
    if (counter == 0) {
      return 'Contador zerado';
    } else if (counter < 0) {
      return 'Contador positivo $counter';
    } else {
      return 'Contador negativo $counter';
    }
  }

  get counterColor => _counterColor;

  void increment(){
    _couter++;
    _counterColor = Colors.green;
    notifyListeners();
  }

  void decrement(){
    _couter--;
    _counterColor = Colors.red;
    notifyListeners();
  }

  void reset(){
    _couter = 0;
    _counterColor = Colors.blue;
    notifyListeners();
  }

}