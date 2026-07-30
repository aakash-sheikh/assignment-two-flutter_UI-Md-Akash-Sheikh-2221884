import 'package:flutter/material.dart';

class Page4Profile extends StatelessWidget {
  const Page4Profile({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 12),
            const Text('User Profile', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 16),
            const CircleAvatar(
              radius: 45,
              backgroundImage: AssetImage('assets/images/profile.jpg'),
            ),
            const SizedBox(height: 24),
            Align(
              alignment: Alignment.centerLeft,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text('Name', style: TextStyle(fontSize: 12, color: Color.fromARGB(255, 177, 177, 181))),
                  Text('Md. Akash Sheikh', style: TextStyle(fontWeight: FontWeight.w600)),
                  SizedBox(height: 16),
                  Text('Student ID', style: TextStyle(fontSize: 12, color: Colors.grey)),
                  Text('2221884', style: TextStyle(fontWeight: FontWeight.w600)),
                  SizedBox(height: 16),
                  Text('Email', style: TextStyle(fontSize: 12, color: Colors.grey)),
                  Text('2221884@iub.edu.bd', style: TextStyle(fontWeight: FontWeight.w600)),
                  SizedBox(height: 16),
                  Text('Bio / Story', style: TextStyle(fontSize: 12, color: Colors.grey)),
                  Text(
                    'Computer Science and Engineering (CSE) student at Independent University, Bangladesh (IUB) and Student on Duty (SoD) at the IUB Registrar\'s Office. Passionate about software development, technology, and continuous learning, with strong communication and administrative skills.',
                    style: TextStyle(height: 1.4),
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