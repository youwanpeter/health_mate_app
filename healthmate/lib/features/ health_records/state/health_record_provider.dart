import 'package:flutter/material.dart';
import '../data/health_record_model.dart';
import '../data/health_record_db.dart';

class HealthRecordProvider extends ChangeNotifier {
  final _db = HealthRecordDb.instance;

  List<HealthRecord> _records = [];
  List<HealthRecord> get records => _records;

  bool _loading = false;
  bool get loading => _loading;

  Future<void> loadRecords() async {
    _loading = true;
    notifyListeners();

    _records = await _db.getAllRecords();

    _loading = false;
    notifyListeners();
  }

  Future<void> addRecord(HealthRecord record) async {
    await _db.insertRecord(record);
    await loadRecords();
  }

  Future<void> updateRecord(HealthRecord record) async {
    await _db.updateRecord(record);
    await loadRecords();
  }

  Future<void> deleteRecord(int id) async {
    await _db.deleteRecord(id);
    await loadRecords();
  }

  Future<void> filterByDate(String date) async {
    _loading = true;
    notifyListeners();
    _records = await _db.getRecordsByDate(date);
    _loading = false;
    notifyListeners();
  }

  int getTodayWater(String todayDate) {
    return _records
        .where((r) => r.date == todayDate)
        .fold(0, (sum, r) => sum + r.water);
  }
}
