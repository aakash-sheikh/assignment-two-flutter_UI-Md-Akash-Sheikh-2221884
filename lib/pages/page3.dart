import 'package:flutter/material.dart';
import 'shared_top_bar.dart';

class Page3Cards extends StatelessWidget {
  const Page3Cards({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const TopBar(),
            const SizedBox(height: 20),
            const Text('My Cards', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              height: 180,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(color: const Color.fromARGB(246, 113, 5, 41), borderRadius: BorderRadius.circular(16)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(width: 36, height: 24, color: const Color.fromARGB(255, 211, 156, 0)),
                      const Text('MTB BANK', style: TextStyle(color:  Color.fromARGB(255, 211, 156, 0), fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const Text('4567  ****  ****  1234',
                      style: TextStyle(color: Colors.white, fontSize: 18, letterSpacing: 2)),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('CARD HOLDER', style: TextStyle(color: Colors.white54, fontSize: 10)),
                          Text('MD. AKASH SHEIKH', style: TextStyle(color: Colors.white, fontSize: 12)),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('EXPIRES', style: TextStyle(color: Colors.white54, fontSize: 10)),
                          Text('12/28', style: TextStyle(color: Colors.white, fontSize: 12)),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: const [
                _CardAction(icon: Icons.close, label: 'Block'),
                _CardAction(icon: Icons.dashboard_outlined, label: 'Details'),
                _CardAction(icon: Icons.info_outline, label: 'Limit'),
              ],
            ),
            const SizedBox(height: 24),
            const Text('Linked Accounts', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const CircleAvatar(backgroundColor: Colors.deepPurple, child: Text('S', style: TextStyle(color: Colors.white))),
              title: const Text('Shared Savings'),
              subtitle: const Text('\$5,500.00'),
              trailing: const Icon(Icons.chevron_right),
            ),
          ],
        ),
      ),
    );
  }
}

class _CardAction extends StatelessWidget {
  final IconData icon;
  final String label;
  const _CardAction({required this.icon, required this.label});
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(radius: 22, backgroundColor: Colors.grey.shade100, child: Icon(icon, color: Colors.black87)),
        const SizedBox(height: 6),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}