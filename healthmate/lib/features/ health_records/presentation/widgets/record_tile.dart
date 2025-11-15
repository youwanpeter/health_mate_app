import 'package:flutter/material.dart';
import '../../data/health_record_model.dart';

class RecordTile extends StatelessWidget {
  final HealthRecord record;
  final VoidCallback? onDelete;
  final VoidCallback? onEdit;

  const RecordTile({
    super.key,
    required this.record,
    this.onDelete,
    this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(record.date),
      subtitle: Text(
        'Steps: ${record.steps}, Calories: ${record.calories}, Water: ${record.water} ml',
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(icon: const Icon(Icons.edit), onPressed: onEdit),
          IconButton(icon: const Icon(Icons.delete), onPressed: onDelete),
        ],
      ),
    );
  }
}
