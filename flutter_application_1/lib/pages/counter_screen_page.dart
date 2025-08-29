import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'counter_controller.dart';

class CounterScreen extends StatelessWidget {
  const CounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<CounterController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Contador Interativo'),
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
                  color: controller.counterColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: controller.counterColor, width: 2),
                ),
                child: Column(
                  children: [
                    const Text(
                      'Valor do Contador:',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      '${controller.counter}',
                      style: TextStyle(
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                        color: controller.counterColor,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Text(
                controller.message,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey.shade700,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton.icon(
                    onPressed: controller.decrement,
                    icon: const Icon(Icons.remove),
                    label: const Text('Decrementar'),
                  ),
                  ElevatedButton.icon(
                    onPressed: controller.reset,
                    icon: const Icon(Icons.refresh),
                    label: const Text('Resetar'),
                  ),
                  ElevatedButton.icon(
                    onPressed: controller.increment,
                    icon: const Icon(Icons.add),
                    label: const Text('Incrementar'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
