import 'package:flutter/material.dart';

class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<CounterScreen> {
  int counter = 0;
  String message = 'Toque os botões para alterar o contador';
  Color counterColor = Colors.blue;

  void incrementCounter() {
   counter++;
   updateMessage();
   updateColor();
  }

  void drecementCounter() {
    setState(() {
      counter--;
    });
  }

  void resetCouter() {
    setState(() {
      counter = 0;
      message = 'Contador resetado';
      counterColor = Colors.blue;
    });
  }

  void updateMessage() {
    if (counter == 0) {
      message = 'Contador Zerado';
    } else if (counter > 0) {
      message = 'Contador Positivo ${counter}';
    } else {
      message = 'Contador Negativo ${counter}';
    }
  }

  void updateColor() {
    if (counter > 0) {
      counterColor = Colors.green;
    } else if (counter < 0) {
      counterColor = Colors.red;
    } else {
      counterColor = Colors.blue;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text('Contador Interativo'),
          backgroundColor: Colors.purpleAccent,
        ),
        body: Center(
          child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: counterColor.withAlpha(1),
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: counterColor, width: 2),
                    ),
                    child: Column(
                      children: [
                        const Text('Valor do Contador:',
                            style: TextStyle(
                                fontSize: 18, fontWeight: FontWeight.w500)),
                        const SizedBox(
                          height: 10,
                        ),
                        Text(
                          '$counter',
                          style: TextStyle(
                            fontSize: 48,
                            fontWeight: FontWeight.bold,
                            color: counterColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Text(
                    message,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey.shade700,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 40,),
                  Row( 
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ElevatedButton.icon(onPressed: drecementCounter, 
                      label: Text(
                        'Decrementar',
                      ))
                    ]
                  )
                ],
              )),
        ));
  }
} 