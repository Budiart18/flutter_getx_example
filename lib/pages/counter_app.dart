import 'package:d_method/d_method.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CounterApp extends StatelessWidget {
  const CounterApp({super.key});

  @override
  Widget build(BuildContext context) {
    DMethod.printBasic('body() - CounterApp');
    final counter = 1.obs;
    return Scaffold(
      appBar: AppBar(title: Text('Counter App'), centerTitle: true),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton.filled(
              onPressed: () {
                counter.value -= 1;
              },
              icon: Icon(Icons.remove),
            ),
            SizedBox(width: 20),
            Obx(() {
              int number = counter.value;
              return Text('$number', style: Theme.of(context).textTheme.displaySmall);
            }),
            SizedBox(width: 20),
            IconButton.filled(
              onPressed: () {
                counter.value += 1;
              },
              icon: Icon(Icons.add),
            ),
          ],
        ),
      ),
    );
  }
}
