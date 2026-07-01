import 'package:flutter/material.dart';

class StudentDashboard extends StatelessWidget {
  const StudentDashboard({super.key});

  final message = 'Logout clicked';
  final studentName = "Glozer Nae Alolod";
  final studentID = "558061";
  final studentCourse = "BSIT - 3rd Year";
  final email = "g.alolod.558061@umindanao.edu.ph";
  final phoneNumber = "09935033264";
  final address = "Davao City, Philippines";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Student Dashboard"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              print(message);
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 50,
                  backgroundImage: AssetImage('asset/avatar.jpg'),
                ),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      studentName,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text("ID: $studentID"),
                    Text("Course: $studentCourse"),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 20),

            Card(
              elevation: 4,
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.email),
                    title: Text(email),
                  ),
                  ListTile(
                    leading: const Icon(Icons.phone),
                    title: Text(phoneNumber),
                  ),
                  ListTile(
                    leading: const Icon(Icons.home),
                    title: Text(address),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Subjects",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                Card(
                  child: ListTile(
                    title: const Text("Mobile App Development"),
                    subtitle: const Text("Instructor: Mr.Smith\nSchedule: Mon/Wed 10:00 - 11:30 AM"),
                  ),
                ),
                Card(
                  child: ListTile(
                    title: const Text("Database Systems"),
                    subtitle: const Text("Instructor: Mrs. Garcia\nSchedule: Tue/Thu 1:00 - 2:30 PM"),
                  ),
                ),
                Card(
                  child: ListTile(
                    title: const Text("Operating Systems"),
                    subtitle: const Text("Instructor: Dr. Lee\nSchedule: Fri 8:00 - 11:00 AM"),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          print("Add Subject Clicked!");
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
