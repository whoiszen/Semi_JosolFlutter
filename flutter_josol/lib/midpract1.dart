// import 'package:flutter/material.dart';

// void main() => runApp(MyLessonApp());

// class MyLessonApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: Scaffold(
//         appBar: AppBar(
//           title: Text('Flutter Lesson'),
//         ),
//         body: Center(
//           child: Card(
//             elevation: 8,
//             margin: EdgeInsets.all(20),
//             child: Padding(
//               padding: const EdgeInsets.all(20),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   Image.asset( 'assets/onggoy.jpeg/'
//                     width: 100,
//                   ),
//                   SizedBox(height: 10),
//                   Text(
//                     'Flutter Card',
//                     style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
//                   ),
//                   SizedBox(height: 10),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Icon(Icons.star, color: Colors.orange),
//                       Icon(Icons.star, color: Colors.orange),
//                       Icon(Icons.star, color: Colors.orange),
//                       Icon(Icons.star_half, color: Colors.orange),
//                       Icon(Icons.star_border, color: Colors.orange),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
//  child:
//               Column(
//                 crossAxisAlignment:crossAxisAlignment.start,
//                 children: [
//                   Text('First'),
//                   Text('Second'),
//                   Text('Third')
//                 ],
//               ),
//               Row(
//                 mainAxisAlignment:MainAxisAlignment.center,
//                 children:[
//                   Icon(Icons.star),
//                   Text('Starred'),
//                 ],
//               ),
//          // 🔵 Container with Padding only
//               Container(
//                 color: Colors.blue[100],
//                 padding: EdgeInsets.all(20),
//                 child: Text(
//                   'Padding only',
//                   style: TextStyle(fontSize: 16),
//                 ),
//               ),

//               SizedBox(height: 20),

//               // 🔴 Container with Margin only
//               Container(
//                 color: Colors.red[100],
//                 margin: EdgeInsets.all(20),
//                 child: Text(
//                   'Margin only',
//                   style: TextStyle(fontSize: 16),
//                 ),
//               ),

//               SizedBox(height: 20),

//               // 🟢 Container with Padding + Margin
//               Container(
//                 margin: EdgeInsets.all(15),
//                 padding: EdgeInsets.all(25),
//                 color: Colors.green[100],
//                 child: Text(
//                   'Padding + Margin',
//                   style: TextStyle(fontSize: 16),
//                 ),
//               ),

//               SizedBox(height: 20),

//               // 🟣 Container with specific side padding and margin
//               Container(
//                 margin: EdgeInsets.symmetric(horizontal: 40),
//                 padding: EdgeInsets.only(top: 10, bottom: 30),
//                 color: Colors.purple[100],
//                 child: Text(
//                   'Symmetric & Only EdgeInsets',
//                   style: TextStyle(fontSize: 16),
//                 ),
//               ),