import 'package:flutter/material.dart';
import 'package:home_practice/provider_code/providers/counter_screen_provider.dart';
import 'package:provider/provider.dart';

class CounterScreen extends StatelessWidget {
  const CounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Consumer<CounterScreenProvider>(
          builder: (context, counterProvider, child) {
            return Text(
              counterProvider.counter.toString(),
              style: TextStyle(fontSize: 50),
            );
          },
        ),
      ),
      floatingActionButton: IconButton(
        onPressed: () {
          context.read<CounterScreenProvider>().incrementCounter();
        },
        icon: Icon(Icons.add),
      ),
    );
  }
}
