import 'package:flutter/material.dart';

class TopBar extends StatelessWidget {
  const TopBar({super.key});
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: const [
            CircleAvatar(
              backgroundImage: AssetImage('assets/images/profile.jpg'),
            ),
            SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Welcome back,', style: TextStyle(fontSize: 12, color: Colors.grey)),
                Text('Md. Akash Sheikh', style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
          ],
        ),
        Icon(Icons.notifications_none),
      ],
    );
  }
}