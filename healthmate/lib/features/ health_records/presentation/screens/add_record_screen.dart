import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../data/health_record_model.dart';
import '../../state/health_record_provider.dart';

class AddRecordScreen extends StatefulWidget {
  final HealthRecord? existingRecord;
  const AddRecordScreen({super.key, this.existingRecord});

  @override
  State<AddRecordScreen> createState() => _AddRecordScreenState();
}

class _AddRecordScreenState extends State<AddRecordScreen> {
  final _formKey = GlobalKey<FormState>();
  String? _date; // yyyy-mm-dd
  final _stepsCtrl = TextEditingController();
  final _caloriesCtrl = TextEditingController();
  final _waterCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();

    final r = widget.existingRecord;
    if (r != null) {
      _date = r.date;
      _stepsCtrl.text = r.steps.toString();
      _caloriesCtrl.text = r.calories.toString();
      _waterCtrl.text = r.water.toString();
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.read<HealthRecordProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Add Health Record')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextButton.icon(
                icon: const Icon(Icons.calendar_today),
                label: Text(_date ?? 'Select Date'),
                onPressed: () async {
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime(2020),
                    lastDate: DateTime(2100),
                  );
                  if (picked != null) {
                    setState(() {
                      _date = picked.toIso8601String().substring(0, 10);
                    });
                  }
                },
              ),
              TextFormField(
                controller: _stepsCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Steps walked'),
                validator: (v) => v == null || v.isEmpty ? 'Enter steps' : null,
              ),
              TextFormField(
                controller: _caloriesCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Calories burned'),
                validator: (v) =>
                    v == null || v.isEmpty ? 'Enter calories' : null,
              ),
              TextFormField(
                controller: _waterCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Water intake (ml)',
                ),
                validator: (v) =>
                    v == null || v.isEmpty ? 'Enter water amount' : null,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () async {
                  if (_date == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Please choose a date')),
                    );
                    return;
                  }
                  if (_formKey.currentState!.validate()) {
                    final record = HealthRecord(
                      date: _date!,
                      steps: int.parse(_stepsCtrl.text),
                      calories: int.parse(_caloriesCtrl.text),
                      water: int.parse(_waterCtrl.text),
                    );

                    await provider.addRecord(record);
                    Navigator.pop(context);
                  }
                },
                child: const Text('Save'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
