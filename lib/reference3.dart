import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

// Root widget of the app
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'School Info App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: SchoolHomePage(), // Main screen with bottom nav
    );
  }
}

class SchoolHomePage extends StatefulWidget {
  @override
  State<SchoolHomePage> createState() => _SchoolHomePageState();
}

class _SchoolHomePageState extends State<SchoolHomePage> {
  // Index for currently selected bottom nav item
  int _selectedIndex = 0;

  // List of widgets for different bottom nav tabs (for demo purposes)
  static const List<Widget> _pages = <Widget>[
    // For simplicity, reuse the same page
    Text('Home Page Content', style: TextStyle(fontSize: 24)),
    Text('Students Page Content', style: TextStyle(fontSize: 24)),
    Text('Settings Page Content', style: TextStyle(fontSize: 24)),
  ];

  // Change selected index on tap
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Greenwood High School'),
        centerTitle: true,
        leading: Tooltip(
          message: 'School Logo',
          child: Padding(
            padding: EdgeInsets.all(8.0),
            child: Image.asset(
              'assets/images/school_logo.png',
              fit: BoxFit.contain,
            ),
          ),
        ),
        actions: [
          Tooltip(
            message: 'School Website',
            child: IconButton(
              icon: Icon(Icons.public),
              onPressed: () {},
            ),
          ),
        ],
      ),

      // If selected tab is 0 (Home), show the detailed info page,
      // else show simple placeholder texts for other tabs
      body: _selectedIndex == 0
          ? SingleChildScrollView(
              // Make scrollable if content overflows
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header text
                    Text(
                      'Student Information',
                      style:
                          TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                    ),

                    SizedBox(height: 16),

                    // Decorated container around student info
                    Container(
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.blue.shade50, // Light blue background
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 8,
                            offset: Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Column(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(8.0),
                                  child: Image.network(
                                    'https://i.pravatar.cc/300',
                                    height: 150,
                                    width: 150,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                SizedBox(height: 8),
                                Text('John Doe',
                                    style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.w600)),
                                Text('Grade 10',
                                    style: TextStyle(color: Colors.grey[600])),
                              ],
                            ),
                          ),
                          SizedBox(width: 16),
                          Expanded(
                            flex: 3,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Tooltip(
                                      message: 'Age',
                                      child:
                                          Icon(Icons.cake, color: Colors.orange),
                                    ),
                                    SizedBox(width: 8),
                                    Text('Age: 15'),
                                  ],
                                ),
                                SizedBox(height: 8),
                                Row(
                                  children: [
                                    Tooltip(
                                      message: 'Home Address',
                                      child: Icon(Icons.home, color: Colors.green),
                                    ),
                                    SizedBox(width: 8),
                                    Flexible(
                                        child: Text(
                                            '123 Greenway Street, Springfield')),
                                  ],
                                ),
                                SizedBox(height: 8),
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
                    ),

                    SizedBox(height: 32),

                    Text(
                      'Subjects Enrolled',
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),

                    SizedBox(height: 16),

                    // Subjects row with decoration
                    Container(
                      padding: EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 6,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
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
                    ),
                  ],
                ),
              ),
            )
          : Center(child: _pages[_selectedIndex]),

      // Bottom navigation bar with icons and labels
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex, // Highlight selected item
        onTap: _onItemTapped, // Update selected index on tap
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
            tooltip: 'Home Page',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.school),
            label: 'Students',
            tooltip: 'Student List',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
            tooltip: 'App Settings',
          ),
        ],
      ),
    );
  }
}
