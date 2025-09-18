import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Expanded Demo',
      home: Scaffold(
        appBar: AppBar(title: Text('Expanded Widget Example')),
        body: Column(
          children: [
            Container(
              height: 100,
              color: Colors.red,
              child: Center(child: Text('Top (100px)', style: TextStyle(color: Colors.white))),
            ),
            Expanded(
              child: Container(
                color: Colors.blue,
                child: Center(child: Text('Expanded (fills remaining space)', style: TextStyle(color: Colors.white))),
              ),
            ),
            Container(
              height: 100,
              color: Colors.green,
              child: Center(child: Text('Bottom (100px)', style: TextStyle(color: Colors.white))),
            ),
          ],
        ),
      ),
    );
  }
}
