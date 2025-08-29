import 'package:flutter/material.dart';
import 'package:flutter_application_1/examples/charge_notifer_counter_screen.dart';
import 'package:flutter_application_1/examples/counter_controller.dart';
import 'package:provider/provider.dart';
import 'counter_controller.dart';
import 'counter_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => CounterController(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Contador com Provider',
      theme: ThemeData(primarySwatch: Colors.purple),
      home: const CounterScreen(),
    );
  }
}
