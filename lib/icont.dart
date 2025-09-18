import 'package:flutter/material.dart';

void main() {
  runApp(TooltipIconDemo());
}

class TooltipIconDemo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Icon Tooltip Demo',
      home: Scaffold(
        appBar: AppBar(title: Text('Icon with Tooltip')),
        body: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Tooltip(
                message: 'Home Icon',
                child: Icon(Icons.home, size: 50, color: Colors.blue),
              ),
              SizedBox(width: 30),
              Tooltip(
                message: 'Search Icon',
                child: Icon(Icons.search, size: 50, color: Colors.green),
              ),
              SizedBox(width: 30),
              Tooltip(
                message: 'Settings Icon',
                child: Icon(Icons.settings, size: 50, color: Colors.orange),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
