import 'package:flutter/material.dart';
import 'shared_top_bar.dart';

class Page2Reports extends StatelessWidget {
  const Page2Reports({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = [
      {'name': 'Food & Drink', 'amt': '\$450.00', 'pct': 0.35, 'color': const Color.fromARGB(255, 54, 143, 244)},
      {'name': 'Shopping', 'amt': '\$620.00', 'pct': 0.45, 'color': const Color.fromARGB(255, 208, 5, 5)},
      {'name': 'Housing', 'amt': '\$280.00', 'pct': 0.22, 'color': Colors.orange},
      {'name': 'Transport', 'amt': '\$150.00', 'pct': 0.12, 'color': Colors.green},
      {'name': 'Other', 'amt': '\$70.00', 'pct': 0.06, 'color': Colors.grey},
    ];

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const TopBar(),
            const SizedBox(height: 20),
            const Text('Monthly Spending Report', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(12)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text('Total Expenses (Last 29 days)', style: TextStyle(fontSize: 12, color: Colors.grey)),
                  SizedBox(height: 6),
                  Text('-\$1270.00', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.red)),
                  SizedBox(height: 4),
                  Text('↑ Up 12% from last month', style: TextStyle(fontSize: 12, color: Colors.red)),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Text('Spending Breakdown', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            ...categories.map((c) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(c['name'] as String, style: const TextStyle(fontSize: 13)),
                          Text('${c['amt']} (${((c['pct'] as double) * 100).round()}%)', style: const TextStyle(fontSize: 13)),
                        ],
                      ),
                      const SizedBox(height: 4),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(6),
                        child: LinearProgressIndicator(
                          value: c['pct'] as double,
                          minHeight: 6,
                          backgroundColor: Colors.grey.shade200,
                          color: c['color'] as Color,
                        ),
                      ),
                    ],
                  ),
                )),
          ],
        ),
      ),
    );
  }
}