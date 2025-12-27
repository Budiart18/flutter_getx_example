import 'package:d_method/d_method.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CounterAppSetState extends StatefulWidget {
  const CounterAppSetState({super.key});

  @override
  State<CounterAppSetState> createState() => _CounterAppSetStateState();
}

class _CounterAppSetStateState extends State<CounterAppSetState> {
  int counter = 1;

  @override
  Widget build(BuildContext context) {
    DMethod.printBasic('body() - CounterAppSetState');
    return Scaffold(
      appBar: AppBar(title: Text('Counter App'), centerTitle: true),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton.filled(
              onPressed: () {
                setState(() {
                  counter -= 1;
                });
              },
              icon: Icon(Icons.remove),
            ),
            SizedBox(width: 20),
            Text('$counter', style: Theme.of(context).textTheme.displaySmall),
            SizedBox(width: 20),
            IconButton.filled(
              onPressed: () {
                setState(() {
                  counter += 1;
                });
              },
              icon: Icon(Icons.add),
            ),
          ],
        ),
      ),
    );
  }
}
