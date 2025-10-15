import 'package:flutter/material.dart'; // Import the Flutter Material package (gives access to widgets, colors, etc.)

void main() {
  runApp(MyApp()); // Entry point of the app — runs the MyApp widget
}

// Main app widget that extends StatelessWidget (no internal state)
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp( // Root of the app that provides navigation and theming
      title: 'Padding & Margin Demo', // App title (used in Android/iOS app switcher)
      home: Scaffold( // Basic page layout structure (app bar + body)
        appBar: AppBar( // Top app bar
          title: Text('Padding, Margin, and Container'), // Title in the app bar
          backgroundColor: Colors.blue, // Set background color of app bar
        ),
        body: Center( // Center the content horizontally and vertically (based on available space)
          child: Column( // Column arranges widgets vertically
            crossAxisAlignment: CrossAxisAlignment.start, // Align children to the start (left side) of the horizontal axis
            mainAxisSize: MainAxisSize.min, // Shrinks the column to fit its children vertically
            children: [

              // -------------------------
              // First group of Text widgets
              // -------------------------
              Column( // A nested column for grouping two texts
                crossAxisAlignment: CrossAxisAlignment.start, // Aligns the texts to the left
                children: [
                  Text('Text 1'), // First text
                  Text('Text 2'), // Second text
                ],
              ),

              SizedBox(height: 20), // Adds vertical space (20 pixels) between the two sections

              // -------------------------
              // Second container with a styled background and inner column
              // -------------------------
              Container(
                padding: EdgeInsets.all(16), // Adds 16 pixels of padding on all sides inside the container
                color: Colors.grey[600], // Sets background color to a dark grey (shade 600)
                child: Column( // Nested column inside the container
                  crossAxisAlignment: CrossAxisAlignment.end, // Aligns the texts to the right side
                  children: [
                    Text('Text 1'), // First text
                    Text('Text 2'), // Second text
                    Text('Text 3'), // Third text
                  ],
                ),
              ),
              Column(
                children: [
                  Container(
                    padding: EdgeInsets.all(10),
                    color: Colors.green[500],
                    child: Row(
                      crossAxisAlignment:CrossAxisAlignment.center
                    )
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
