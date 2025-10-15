import 'package:flutter/material.dart';

void main(){
  runApp(MyApp());
}

class MyApp extends StatelessWidget{
  final List<Map<String, dynamic>> studName = [
    {'name': 'Althea', 'grade': 'first'},
    {'name': 'Adam', 'grade': 'second'},
    {'name': 'Jea', 'grade': 'third'},
    {'name': 'Bruce', 'grade': 'kinder'},
   
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
    home: Scaffold(
      appBar: AppBar(
        title:  Text('Students Information List'),
      ),
      body: ListView.builder(
        itemCount: studName.length,
        itemBuilder: (context, index){

          final students = studName[index];
          return Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              leading:const Icon(Icons.person_rounded),
              title:Text(students['name']),
              subtitle:Text(students['grade']),
              onTap:(){
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('${students['name']} is on ${students['grade']}')
                  ),
                
                );
              },
            ),
          );
        }
      ),
    ),
    );
  }
}