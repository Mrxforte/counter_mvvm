import 'package:counter_mvvm/counter_view_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CounterView extends StatelessWidget {
  const CounterView({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<CounterViewModel>(
      create: (_) => CounterViewModel(),
      child: Consumer<CounterViewModel>(
        builder: (context, value, child) {
          return Scaffold(
            appBar: AppBar(title: const Text('Counter MVVM')),
            body: Center(child: Text('Counter Value: ${value.counter}')),
            floatingActionButton: FloatingActionButton(
              child: const Icon(Icons.add),
              onPressed: value.increment,
            ),
          );
        },
      ),
    );
  }
}
