import 'package:flutter/material.dart';
import 'package:flutter_application_1/components/custom_card.dart';
import 'package:flutter_application_1/examples/simple_change_notifier_example.dart';
import 'package:flutter_application_1/examples/simple_value_notifier_example (2).dart';
import 'package:flutter_application_1/pages/counter_screen_page.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text('Home Screen'),
          backgroundColor: const Color.fromARGB(255, 255, 0, 0),
          centerTitle: true,
        ),
        body: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Expanded(
                  child: ListView(
                    children: [
                      CustomCard(
                          title: 'Counter Screen',
                          description: 'Exemplo Contador',
                          icon: Icons.add_circle_outline,
                          destination: SimpleChangeNotifierExample(), 
                          )
                    ],
                  ),
                )
              ],
            )));
  }
}
