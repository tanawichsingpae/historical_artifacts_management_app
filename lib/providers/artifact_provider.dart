import 'package:flutter/foundation.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../models/historical_artifact.dart';

class ArtifactProvider with ChangeNotifier {
  static const String _dbName = 'artifacts.db';
  static const String _tableName = 'historical_artifacts';

  Database? _database;
  List<HistoricalArtifact> _artifacts = [];

  List<HistoricalArtifact> get artifacts => [..._artifacts];

  ArtifactProvider() {
    fetchAndSetArtifacts();
  }

  Future<void> _initDatabase() async {
    if (_database != null) return;
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, _dbName);

    _database = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE $_tableName(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT,
            origin TEXT,
            period TEXT,
            material TEXT,
            description TEXT
          )
        ''');
      },
    );
  }

  Future<void> addArtifact(HistoricalArtifact artifact) async {
    await _initDatabase();
    await _database!.insert(_tableName, artifact.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace);
    await fetchAndSetArtifacts();
  }

  Future<void> fetchAndSetArtifacts() async {
    await _initDatabase();
    final dataList = await _database!.query(_tableName);
    _artifacts =
        dataList.map((item) => HistoricalArtifact.fromMap(item)).toList();
    notifyListeners();
  }

  Future<void> updateArtifact(HistoricalArtifact artifact) async {
    await _initDatabase();
    await _database!.update(
      _tableName,
      artifact.toMap(),
      where: 'id = ?',
      whereArgs: [artifact.id],
    );
    await fetchAndSetArtifacts();
  }

  Future<void> deleteArtifact(int id) async {
    await _initDatabase();
    await _database!.delete(_tableName, where: 'id = ?', whereArgs: [id]);
    await fetchAndSetArtifacts();
  }
}
