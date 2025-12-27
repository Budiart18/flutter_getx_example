import 'package:flutter/material.dart';
import 'package:flutter_getx_example/pages/counter_app_setstate.dart';
import 'package:flutter_getx_example/pages/counter_app.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text('Home Page')),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => CounterApp()),
              );
            },
            child: Text('Counter App'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => CounterAppSetState()),
              );
            },
            child: Text('Counter App setState'),
          ),
          ElevatedButton(onPressed: () {}, child: Text('Realtime Input App')),
        ],
      ),
    );
  }
}
