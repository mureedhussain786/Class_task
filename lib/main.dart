import 'package:flutter/material.dart';

void main() {
  runApp(const MyFirstApp());
}

class MyFirstApp extends StatelessWidget {
  const MyFirstApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My First Flutter App',
      // Using a modern material design setup
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      // Hide the debug banner for a cleaner look
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Customize the AppBar according to requirements
      appBar: AppBar(
        // Blue background color
        backgroundColor: Colors.blue,
        // Centered title
        centerTitle: true,
        title: const Text(
          'My First Flutter App',
          style: TextStyle(
            color: Colors.white, // Ensure text is visible on blue background
            fontWeight: FontWeight.bold,
          ),
        ),
        // Leading menu icon
        leading: IconButton(
          icon: const Icon(Icons.menu, color: Colors.white),
          onPressed: () {
            // Action for menu icon
          },
        ),
        // Notifications icon on the right
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications, color: Colors.white),
            onPressed: () {
              // Action for notification icon
            },
          ),
        ],
      ),
      // Use Center and SingleChildScrollView to ensure responsiveness and centering
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            // Padding around the entire column
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Display the user's uploaded profile picture
                const CircleAvatar(
                  radius: 75,
                  backgroundImage: AssetImage('assets/flutter_logo.png'),
                ),
                
                // Add spacing using SizedBox
                const SizedBox(height: 32),
                
                // Name Text
                const Text(
                  'Name: Muhammad Mureed',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                  textAlign: TextAlign.center,
                ),
                
                const SizedBox(height: 12),
                
                // Course Text
                const Text(
                  'Course: Flutter Development',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    color: Colors.blueGrey,
                  ),
                  textAlign: TextAlign.center,
                ),
                
                const SizedBox(height: 24),
                
                // Short welcome message
                Container(
                  padding: const EdgeInsets.all(16.0),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade50,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.blue.shade200),
                  ),
                  child: const Text(
                    'Welcome to my very first Flutter application! I am excited to learn mobile app development and build amazing modern apps.',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.black87,
                      height: 1.5, // Better line height for readability
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
