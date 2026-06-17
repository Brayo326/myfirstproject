import 'package:flutter/material.dart';

void main() {
  runApp(EcoHabitTrackerApp());
}

class EcoHabitTrackerApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Eco Habit Tracker',
      theme: ThemeData(primarySwatch: Colors.green),
      home: HabitHomePage(),
    );
  }
}

class HabitHomePage extends StatefulWidget {
  @override
  _HabitHomePageState createState() => _HabitHomePageState();
}

class _HabitHomePageState extends State<HabitHomePage> {
  final List<String> habits = [
    "Recycle today",
    "Carry reusable water bottles",
    "Use Public Transport",
    "Avoid single-use plastics",
  ];
  final Map<String, bool> habitStatus = {};
  @override
  void initState() {
    super.initState();
    // Initialize all habits as incomplete
    for (var habit in habits) {
      habitStatus[habit] = false;
    }
  }

  int get completedCount => habitStatus.values.where((status) => status).length;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Eco Habit Tracker")),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              children: habits.map((habit) {
                return CheckboxListTile(
                  title: Text(habit),
                  value: habitStatus[habit],
                  onChanged: (bool? value) {
                    setState(() {
                      habitStatus[habit] = value ?? false;
                    });
                  },
                );
              }).toList(),
            ),
          ),
          Container(
            padding: EdgeInsets.all(16),
            child: Text(
              "Your Tree has ${completedCount} leaves today!",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}
