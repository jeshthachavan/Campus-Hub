import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const DashboardScreen(),
    );
  }
}

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F2),
      floatingActionButton: assistButton(),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      body: SafeArea(
        child: Column(
          children: [
            topHeader(),
            navigationRow(),
            mainButtons(),
            dropdownSection(),
            quickUpdates(),
            const Spacer(),
            bottomNav(),
          ],
        ),
      ),
    );
  }
}
Widget topHeader() {
  return Container(
    margin: const EdgeInsets.all(16),
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: const Color(0xFF0A1A3A),
      borderRadius: BorderRadius.circular(16),
    ),
    child: const Center(
      child: Text(
        'LTCE HUB',
        style: TextStyle(
          fontFamily: 'Arial',
          color: Colors.white,
          fontSize: 22,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
  );
}
Widget navigationRow() {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        navText('Home'),
        navText('About'),
        navText('My Profile'),
      ],
    ),
  );
}

Widget navText(String title) {
  return Text(
    title,
    style: const TextStyle(
      fontFamily: 'Arial',
      color: Colors.black87,
      fontWeight: FontWeight.w600,
    ),
  );
}
Widget mainButtons() {
  return Padding(
    padding: const EdgeInsets.all(16),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        dashboardButton('Notices'),
        dashboardButton('Calendar'),
        dashboardButton('Feedback'),
      ],
    ),
  );
}

Widget dashboardButton(String title) {
  return Container(
    width: 100,
    height: 60,
    decoration: BoxDecoration(
      color: const Color(0xFF0A1A3A),
      borderRadius: BorderRadius.circular(12),
    ),
    child: Center(
      child: Text(
        title,
        style: const TextStyle(
          fontFamily: 'Arial',
          color: Colors.white,
        ),
      ),
    ),
  );
}
Widget dropdownSection() {
  return Padding(
    padding: const EdgeInsets.all(16),
    child: Column(
      children: [
        dropdownBox('Departments'),
        const SizedBox(height: 12),
        dropdownBox('Years'),
      ],
    ),
  );
}

Widget dropdownBox(String title) {
  return Container(
    height: 50,
    decoration: BoxDecoration(
      color: const Color(0xFF0A1A3A),
      borderRadius: BorderRadius.circular(12),
    ),
    child: Center(
      child: Text(
        title,
        style: const TextStyle(
          fontFamily: 'Arial',
          fontSize: 17,
          color: Colors.white,
        ),
      ),
    ),
  );
}
Widget quickUpdates() {
  return Container(
    margin: const EdgeInsets.all(16),
    height: 150,
    decoration: BoxDecoration(
      color: const Color(0xFF0A1A3A),
      borderRadius: BorderRadius.circular(16),
    ),
    child: const Padding(
      padding: EdgeInsets.all(12),
      child: Text(
        'Quick Updates',
        style: TextStyle(
          fontFamily: 'Arial',
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
  );
}
Widget assistButton() {
  return FloatingActionButton(
    backgroundColor: const Color(0xFF0A1A3A),
    onPressed: () {},
    child: const Text(
      'Assis.',
      style: TextStyle(
        fontFamily: 'Arial',
        color: Colors.white,
        fontSize: 12,
      ),
    ),
  );
}
Widget bottomNav() {
  return Container(
    margin: const EdgeInsets.all(16),
    padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
    decoration: BoxDecoration(
      color: const Color(0xFF0A1A3A),
      borderRadius: BorderRadius.circular(12),
    ),
    child: const Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Home',
          style: TextStyle(fontFamily: 'Arial', color: Colors.white),
        ),
        Text(
          'Notices',
          style: TextStyle(fontFamily: 'Arial', color: Colors.white),
        ),
        Text(
          'Profile',
          style: TextStyle(fontFamily: 'Arial', color: Colors.white),
        ),
      ],
    ),
  );
}
