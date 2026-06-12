import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../models/report_model.dart';

class DatabaseHelper {
  DatabaseHelper._init();

  static final DatabaseHelper instance = DatabaseHelper._init();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'field_report.db');

    return openDatabase(path, version: 1, onCreate: _createDatabase);
  }

  Future<void> _createDatabase(Database db, int version) async {
    await db.execute('''
      CREATE TABLE reports (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        description TEXT NOT NULL,
        latitude REAL,
        longitude REAL,
        imagePath TEXT,
        createdAt TEXT NOT NULL
      )
    ''');
  }

  Future<int> insertReport(Report report) async {
    final db = await database;
    return db.insert('reports', report.toMap());
  }

  Future<List<Report>> getReports() async {
    final db = await database;

    final result = await db.query('reports', orderBy: 'createdAt DESC');

    return result.map((map) => Report.fromMap(map)).toList();
  }

  Future<int> deleteReport(int id) async {
    final db = await database;

    return db.delete('reports', where: 'id = ?', whereArgs: [id]);
  }
}