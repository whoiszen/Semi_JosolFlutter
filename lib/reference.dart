import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

// Root of the application
class MyApp extends StatelessWidget {
  // This widget is the root of the School Info App.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'School Info App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: SchoolHomePage(), // Main screen
      debugShowCheckedModeBanner: false, // Removes debug banner
    );
  }
}

// Main screen widget
class SchoolHomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // The AppBar at the top of the screen
      appBar: AppBar(
        title: Text('Greenwood High School'), // Title of AppBar
        centerTitle: true, // Center the title
        leading: Tooltip(
          // Tooltip when user hovers or taps the icon
          message: 'School Logo',
          child: Padding(
            padding: EdgeInsets.all(8.0), // Add some spacing around image
            child: Image.asset(
              'assets/images/school_logo.png', // Local image asset
              fit: BoxFit.contain,
            ),
          ),
        ),
        actions: [
          Tooltip(
            message: 'School Website',
            child: IconButton(
              icon: Icon(Icons.public), // Icon for website
              onPressed: () {
                // Could link to website or show dialog
              },
            ),
          ),
        ],
      ),

      // Main content of the page
      body: Padding(
        padding: const EdgeInsets.all(16.0), // Padding around the entire body
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start, // Align to start horizontally
          children: [
            Text(
              'Student Information',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 16), // Spacing

            // Flex layout to split screen horizontally using Row
            Row(
              children: [
                // First column (left side) - student profile picture
                Expanded(
                  flex: 2, // Takes 2 parts of total space
                  child: Column(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8.0), // Rounded corners
                        child: Image.network(
                          'https://i.pravatar.cc/300', // Network image of student
                          height: 150,
                          width: 150,
                          fit: BoxFit.cover,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text('John Doe',
                          style: TextStyle(
                              fontSize: 18, fontWeight: FontWeight.w600)),
                      Text('Grade 10', style: TextStyle(color: Colors.grey[600])),
                    ],
                  ),
                ),

                SizedBox(width: 16), // Spacing between columns

                // Second column (right side) - student details
                Expanded(
                  flex: 3, // Takes 3 parts of total space
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Row for Age
                      Row(
                        children: [
                          Tooltip(
                            message: 'Age',
                            child: Icon(Icons.cake, color: Colors.orange),
                          ),
                          SizedBox(width: 8),
                          Text('Age: 15'),
                        ],
                      ),

                      SizedBox(height: 8),

                      // Row for Address
                      Row(
                        children: [
                          Tooltip(
                            message: 'Home Address',
                            child: Icon(Icons.home, color: Colors.green),
                          ),
                          SizedBox(width: 8),
                          Flexible(child: Text('123 Greenway Street, Springfield')),
                        ],
                      ),

                      SizedBox(height: 8),

                      // Row for Email
                      Row(
                        children: [
                          Tooltip(
                            message: 'Email Address',
                            child: Icon(Icons.email, color: Colors.blue),
                          ),
                          SizedBox(width: 8),
                          Text('johndoe@example.com'),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),

            SizedBox(height: 32),

            // Additional section using Flex and Expanded
            Text(
              'Subjects Enrolled',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 16),

            // A Row of subjects equally spaced using Expanded
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly, // Even spacing
              children: [
                Expanded(
                  child: Column(
                    children: [
                      Icon(Icons.science, color: Colors.purple),
                      SizedBox(height: 4),
                      Text('Science'),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    children: [
                      Icon(Icons.calculate, color: Colors.red),
                      SizedBox(height: 4),
                      Text('Math'),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    children: [
                      Icon(Icons.language, color: Colors.blue),
                      SizedBox(height: 4),
                      Text('English'),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    children: [
                      Icon(Icons.public, color: Colors.teal),
                      SizedBox(height: 4),
                      Text('Geography'),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
