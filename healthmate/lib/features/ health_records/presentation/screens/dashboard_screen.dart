import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../state/health_record_provider.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<HealthRecordProvider>();

    final todayStr = DateTime.now().toIso8601String().substring(0, 10);
    final todayWater = provider.getTodayWater(todayStr);

    return Scaffold(
      appBar: AppBar(
        title: const Text('HealthMate Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.list),
            onPressed: () => Navigator.pushNamed(context, '/list'),
          ),
        ],
      ),
      body: Center(
        child: Card(
          margin: const EdgeInsets.all(16),
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  "Today's Summary",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text('Date: $todayStr'),
                const SizedBox(height: 16),
                Text('Total water intake: $todayWater ml',
                    style: const TextStyle(fontSize: 18)),
                const SizedBox(height: 16),
                const Text('Add more records to update today\'s summary.'),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.pushNamed(context, '/add'),
        label: const Text('Add Record'),
        icon: const Icon(Icons.add),
      ),
    );
  }
}
