import 'package:flutter/material.dart';

class ActivityPage extends StatelessWidget {
  const ActivityPage({super.key});

  // Fake activity data
  final List<Map<String, String>> activities = const [
    {
      "name": "Ranzie Kirth",
      "action": "liked your post",
      "time": "2m ago"
    },
    {
      "name": "John Michael",
      "action": "started following you",
      "time": "10m ago"
    },
    {
      "name": "Anna Smith",
      "action": "commented: Nice photo!",
      "time": "1h ago"
    },
    {
      "name": "Pixel Master",
      "action": "liked your post",
      "time": "3h ago"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
        title: const Text(
          "Activity",
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
          ),
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color(0xFFF5F5F5),
                Color(0xFFEAEAEA),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        iconTheme: const IconThemeData(
          color: Colors.black87,
        ),
      ),
      body: ListView.builder(
        itemCount: activities.length,
        itemBuilder: (context, index) {
          final activity = activities[index];

          return ListTile(
            leading: const CircleAvatar(
              backgroundColor: Colors.grey,
              child: Icon(Icons.person, color: Colors.white),
            ),
            title: RichText(
              text: TextSpan(
                style: const TextStyle(
                    fontSize: 14, color: Colors.grey),
                children: [
                  TextSpan(
                    text: activity["name"],
                    style: const TextStyle(
                        fontWeight: FontWeight.bold),
                  ),
                  TextSpan(
                    text: " ${activity["action"]}",
                  ),
                ],
              ),
            ),
            subtitle: Text(
              activity["time"]!,
              style: const TextStyle(fontSize: 12),
            ),
          );
        },
      ),
    );
  }
}