import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F2),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              topHeader(),
              const SizedBox(height: 12),
              navigationRow(),
              mainButtons(context),
              dropdownSection(context),
              quickUpdates(),
            ],
          ),
        ),
      ),
      floatingActionButton: assistButton(),
      bottomNavigationBar: bottomNav(),
    );
  }
}

class FeedbackScreen extends StatelessWidget {
  const FeedbackScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F2),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 18),
                decoration: BoxDecoration(
                  color: const Color(0xFF0A1A3A),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Center(
                  child: Text(
                    'Feedback',
                    style: TextStyle(
                      fontFamily: 'Arial',
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              feedbackButton('Faculty'),
              const SizedBox(height: 12),
              feedbackButton('Canteen'),
              const SizedBox(height: 12),
              feedbackButton('Campus'),
              const SizedBox(height: 12),
              feedbackButton('App'),
            ],
          ),
        ),
      ),
    );
  }
}

Widget feedbackButton(String title) {
  return Container(
    width: 140,
    height: 45,
    decoration: BoxDecoration(
      color: const Color(0xFF0A1A3A),
      borderRadius: BorderRadius.circular(10),
    ),
    child: Center(
      child: Text(
        title,
        style: const TextStyle(
          fontFamily: 'Arial',
          color: Colors.white,
          fontSize: 15,
        ),
      ),
    ),
  );
}

class CalendarScreen extends StatelessWidget {
  const CalendarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F2),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(vertical: 16),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: const Color(0xFF0A1A3A),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Center(
                  child: Text(
                    'Monthly View',
                    style: TextStyle(
                      fontFamily: 'Arial',
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'CURRENT MONTH',
                style: TextStyle(
                  fontFamily: 'Arial',
                  color: Colors.black54,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFF0A1A3A),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      calendarHeader(),
                      Expanded(child: calendarGrid()),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              calendarNavigation(),
            ],
          ),
        ),
      ),
    );
  }
}

Widget calendarHeader() {
  const days = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday'
  ];

  return Row(
    children: days
        .map(
          (day) => Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 10),
              alignment: Alignment.center,
              child: Text(
                day,
                style: TextStyle(
                  fontFamily: 'Arial',
                  color: Colors.white,
                  fontSize: day == 'Wednesday' ? 10 : 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        )
        .toList(),
  );
}

Widget calendarGrid() {
  return Column(
    children: List.generate(
      5,
      (row) => Expanded(
        child: Row(
          children: List.generate(
            7,
            (col) => Expanded(
              child: Container(
                margin: const EdgeInsets.all(2),
                decoration: BoxDecoration(
                  color: const Color(0xFF0A1A3A),
                  border: Border.all(color: Colors.white),
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

Widget calendarNavigation() {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: const [
      CircleAvatar(
        backgroundColor: Color(0xFF0A1A3A),
        child: Icon(Icons.chevron_left, color: Colors.white),
      ),
      CircleAvatar(
        backgroundColor: Color(0xFF0A1A3A),
        child: Icon(Icons.chevron_right, color: Colors.white),
      ),
    ],
  );
}

class DepartmentsScreen extends StatelessWidget {
  const DepartmentsScreen({super.key});

  final List<String> departments = const [
    'Computer Science Engineering',
    'CSE (Artificial Intelligence and Machine Learning)',
    'CSE (Data Science)',
    'CSE (IOT and Cybersecurity)',
    'Mechanical Engineering',
    'Electrical and Telecommunications Engineering',
    'Electrical Engineering',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F2),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A1A3A),
        title: const Text('Departments'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView.builder(
          itemCount: departments.length,
          itemBuilder: (context, index) {
            return departmentCard(departments[index]);
          },
        ),
      ),
    );
  }
}

class YearsScreen extends StatelessWidget {
  const YearsScreen({super.key});

  final List<String> years = const [
    'First Year',
    'Second Year',
    'Third Year',
    'Fourth Year',
    'All Years',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F2),
      body: SafeArea(
        child: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: years.length,
          itemBuilder: (context, index) {
            return yearCard(years[index]);
          },
        ),
      ),
    );
  }
}

class NoticesScreen extends StatelessWidget {
  const NoticesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F2),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              height: 50,
              width: double.infinity,
              color: const Color(0xFF0A1A3A),
              alignment: Alignment.center,
              child: const Text(
                'Notices',
                style: TextStyle(
                  fontFamily: 'Arial',
                  fontSize: 20,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: const [
                  NoticeCard(
                    title:
                        'Mid Semester Examination Schedule Re-Released',
                    date: 'Posted on: 12 Sept 2025',
                  ),
                  NoticeCard(
                    title: 'Holiday Notice',
                    date: 'Posted on: 10 Sept 2025',
                  ),
                  NoticeCard(
                    title: 'Internal Assessment Schedule',
                    date: 'Posted on: 14 Sept 2025',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
Widget mainButtons(BuildContext context) {
  return Padding(
    padding: const EdgeInsets.all(16),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const NoticesScreen()),
            );
          },
          child: dashboardButton('Notices'),
        ),
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const CalendarScreen()),
            );
          },
          child: dashboardButton('Calendar'),
        ),
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const FeedbackScreen()),
            );
          },
          child: dashboardButton('Feedback'),
        ),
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

Widget departmentCard(String name) {
  return Container(
    margin: const EdgeInsets.symmetric(vertical: 8),
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: const Color(0xFF0A1A3A),
      borderRadius: BorderRadius.circular(12),
    ),
    child: Text(
      name,
      style: const TextStyle(
        fontFamily: 'Arial',
        fontSize: 16,
        color: Colors.white,
      ),
    ),
  );
}

Widget yearCard(String title) {
  return Container(
    margin: const EdgeInsets.only(bottom: 12),
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: const Color(0xFF0A1A3A),
      borderRadius: BorderRadius.circular(12),
    ),
    child: Center(
      child: Text(
        title,
        style: const TextStyle(
          fontFamily: 'Arial',
          fontSize: 16,
          color: Colors.white,
        ),
      ),
    ),
  );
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
        'CAMPUS HUB',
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
  return const Padding(
    padding: EdgeInsets.symmetric(horizontal: 16),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text('Rules'),
        Text('About'),
        Text('My Profile'),
      ],
    ),
  );
}

Widget dropdownSection(BuildContext context) {
  return Padding(
    padding: const EdgeInsets.all(16),
    child: Column(
      children: [
        dropdownBox('Departments', () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const DepartmentsScreen()),
          );
        }),
        const SizedBox(height: 12),
        dropdownBox('Years', () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const YearsScreen()),
          );
        }),
      ],
    ),
  );
}

Widget dropdownBox(String title, VoidCallback onTap) {
  return GestureDetector(
    onTap: onTap,
    child: Container(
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
    ),
  );
}

Widget quickUpdates() {
  return Container(
    width: double.infinity,
    margin: const EdgeInsets.all(18),
    height: 180,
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
          fontSize: 18,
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
      style: TextStyle(color: Colors.white),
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
        Text('Rules', style: TextStyle(color: Colors.white)),
        Text('Notices', style: TextStyle(color: Colors.white)),
        Text('Profile', style: TextStyle(color: Colors.white)),
      ],
    ),
  );
}

class NoticeCard extends StatelessWidget {
  final String title;
  final String date;

  const NoticeCard({super.key, required this.title, required this.date});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF0A1A3A),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontFamily: 'Arial',
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
          Align(
            alignment: Alignment.bottomRight,
            child: Text(
              date,
              style: const TextStyle(
                fontFamily: 'Arial',
                color: Colors.white70,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
