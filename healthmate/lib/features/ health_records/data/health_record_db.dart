import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'health_record_model.dart';

class HealthRecordDb {
  static final HealthRecordDb instance = HealthRecordDb._internal();
  HealthRecordDb._internal();

  Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDb();
    return _db!;
  }

  Future<Database> _initDb() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'healthmate.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE health_records (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            date TEXT,
            steps INTEGER,
            calories INTEGER,
            water INTEGER
          )
        ''');
      },
    );
  }

  Future<int> insertRecord(HealthRecord record) async {
    final db = await database;
    return await db.insert('health_records', record.toMap());
  }

  Future<List<HealthRecord>> getAllRecords() async {
    final db = await database;
    final maps = await db.query('health_records', orderBy: 'date DESC');
    return maps.map((m) => HealthRecord.fromMap(m)).toList();
  }

  Future<int> updateRecord(HealthRecord record) async {
    final db = await database;
    return await db.update(
      'health_records',
      record.toMap(),
      where: 'id = ?',
      whereArgs: [record.id],
    );
  }

  Future<int> deleteRecord(int id) async {
    final db = await database;
    return await db.delete(
      'health_records',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<List<HealthRecord>> getRecordsByDate(String date) async {
    final db = await database;
    final maps = await db.query(
      'health_records',
      where: 'date = ?',
      whereArgs: [date],
    );
    return maps.map((m) => HealthRecord.fromMap(m)).toList();
  }
}
