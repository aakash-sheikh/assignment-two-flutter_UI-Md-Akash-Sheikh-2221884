import 'package:flutter/material.dart';
import 'shared_top_bar.dart';

class Page1Home extends StatelessWidget {
  const Page1Home({super.key});

  @override
  Widget build(BuildContext context) {
    final transactions = [
      {'name': 'Chorki', 'sub': 'Entertainment · Today', 'amt': '-\$19.99', 'icon': Icons.movie},
      {'name': 'Coffee Shop', 'sub': 'Food & Drink · Today', 'amt': '-\$4.50', 'icon': Icons.coffee},
      {'name': 'Salary Deposit', 'sub': 'Income · Yesterday', 'amt': '+\$3500.00', 'icon': Icons.attach_money},
      {'name': 'Grocery Store', 'sub': 'Shopping · Yesterday', 'amt': '-\$55.80', 'icon': Icons.shopping_cart},
      {'name': 'Amazon Purchase', 'sub': 'Shopping · 2 days ago', 'amt': '-\$120.45', 'icon': Icons.local_shipping},
    ];

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const TopBar(),
            const SizedBox(height: 20),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 3, 72, 175),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text('Total Balance', style: TextStyle(color: Colors.white70, fontSize: 12)),
                  SizedBox(height: 6),
                  Text('\$1000000', style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
                  SizedBox(height: 10),
                  Text('Savings: \$5,500     Last 29 days: +\$300', style: TextStyle(color: Colors.white70, fontSize: 12)),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _ActionButton(icon: Icons.arrow_upward, label: 'Transfer'),
                _ActionButton(icon: Icons.receipt_long, label: 'Pay Bills'),
                _ActionButton(icon: Icons.trending_up, label: 'Invest'),
              ],
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text('Recent Transactions', style: TextStyle(fontWeight: FontWeight.bold)),
                Text('View All', style: TextStyle(color: Colors.deepPurple, fontSize: 12)),
              ],
            ),
            const SizedBox(height: 8),
            ...transactions.map((t) => ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: CircleAvatar(
                    backgroundColor: Colors.grey.shade200,
                    child: Icon(t['icon'] as IconData, color: Colors.black54, size: 20),
                  ),
                  title: Text(t['name'] as String, style: const TextStyle(fontSize: 14)),
                  subtitle: Text(t['sub'] as String, style: const TextStyle(fontSize: 12)),
                  trailing: Text(
                    t['amt'] as String,
                    style: TextStyle(
                      color: (t['amt'] as String).startsWith('+') ? Colors.green : Colors.black,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                )),
          ],
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  const _ActionButton({required this.icon, required this.label});
  @override
  Widget build(BuildContext context) {
    var circleAvatar = CircleAvatar(radius: 24, backgroundColor: Colors.grey.shade100, child: Icon(icon, color: Colors.deepPurple));
    return Column(
      children: [
        circleAvatar,
        const SizedBox(height: 6),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}