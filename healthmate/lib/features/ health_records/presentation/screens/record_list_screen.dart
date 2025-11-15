import 'package:flutter/material.dart';
import 'package:healthmate/features/%20health_records/presentation/screens/add_record_screen.dart';
import 'package:provider/provider.dart';
import '../../state/health_record_provider.dart';
import '../widgets/record_tile.dart';

class RecordListScreen extends StatefulWidget {
  const RecordListScreen({super.key});

  @override
  State<RecordListScreen> createState() => _RecordListScreenState();
}

class _RecordListScreenState extends State<RecordListScreen> {
  String? _selectedDate;

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<HealthRecordProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Health Records'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => provider.loadRecords(),
          ),
          IconButton(
            icon: const Icon(Icons.calendar_today),
            onPressed: () async {
              final picked = await showDatePicker(
                context: context,
                firstDate: DateTime(2020),
                lastDate: DateTime(2100),
                initialDate: DateTime.now(),
              );
              if (picked != null) {
                final dateStr = picked.toIso8601String().substring(0, 10);
                setState(() => _selectedDate = dateStr);
                provider.filterByDate(dateStr);
              }
            },
          ),
        ],
      ),
      body: provider.loading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: provider.records.length,
              itemBuilder: (_, i) {
                final r = provider.records[i];
                return RecordTile(
                  record: r,
                  onDelete: () => provider.deleteRecord(r.id!),
                  onEdit: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => AddRecordScreen(existingRecord: r),
                      ),
                    );
                  },
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pushNamed(context, '/add'),
        child: const Icon(Icons.add),
      ),
    );
  }
}
