import 'package:flutter/foundation.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../models/my_transaction.dart';

class TransactionProvider with ChangeNotifier {
  static const String _dbName = 'expenses.db';
  static const String _tableName = 'transactions';

  Database? _database;
  List<MyTransaction> _transactions = [];

  TransactionProvider() {
    fetchAndSetTransactions(); // โหลดข้อมูลเมื่อ Provider ถูกสร้าง
  }

  List<MyTransaction> get transactions => [..._transactions];

  // กระบวนการที่ 2: การสร้างฐานข้อมูล
  Future<void> _initDatabase() async {
    if (_database != null) return;
    try {
      final dbPath = await getDatabasesPath();
      final path = join(dbPath, _dbName);
      _database = await openDatabase(
        path,
        version: 1,
        onCreate: (db, version) async {
          if (kDebugMode) {
            print('Creating table $_tableName...');
          }
          await db.execute(
            'CREATE TABLE $_tableName('
            'id INTEGER PRIMARY KEY AUTOINCREMENT, '
            'title TEXT, '
            'amount REAL, '
            'date TEXT, '
            'type TEXT'
            ')',
          );
        },
      );
      if (kDebugMode) {
        print('Database initialized at $path');
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error initializing database: $e');
      }
    }
  }

  // กระบวนการที่ 3: การ Insert
  Future<void> addMyTransaction(
    String title,
    double amount,
    DateTime date,
    TransactionType type,
  ) async {
    await _initDatabase(); // ตรวจสอบว่า DB พร้อมใช้งาน
    if (_database == null) return;

    final newTransaction = MyTransaction(
      title: title,
      amount: amount,
      date: date,
      type: type,
    );

    final id = await _database!.insert(
      _tableName,
      newTransaction.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );

    if (kDebugMode) {
      print('Inserted transaction with id: $id');
    }

    await fetchAndSetTransactions(); // โหลดข้อมูลใหม่หลัง insert
  }

  // กระบวนการที่ 4: การ Read
  Future<void> fetchAndSetTransactions() async {
    await _initDatabase();
    if (_database == null) return;

    final dataList = await _database!.query(_tableName, orderBy: 'date DESC');

    _transactions = dataList
        .map((item) => MyTransaction.fromMap(item))
        .toList();

    if (kDebugMode) {
      print('Fetched ${_transactions.length} transactions.');
    }

    notifyListeners(); // แจ้ง UI ให้วาดใหม่
  }

  // กระบวนการที่ 5: การ Update (รับทั้งอ็อบเจ็กต์ พร้อม id ภายใน)
  Future<void> updateTransaction(MyTransaction tx) async {
    await _initDatabase();
    if (_database == null) return;

    // ต้องมี id ถึงจะอัปเดตได้
    if (tx.id == null) {
      if (kDebugMode) {
        print('updateTransaction: tx.id is null, skip update.');
      }
      return;
    }

    await _database!.update(
      _tableName,
      tx.toMap(),
      where: 'id = ?',
      whereArgs: [tx.id],
      conflictAlgorithm: ConflictAlgorithm.replace,
    );

    await fetchAndSetTransactions();
  }

  // (ตัวเลือก) เมธอดเดิมตามพารามิเตอร์ที่คุณเคยใช้ — ชี้กลับไปหาเมธอดใหม่
  @Deprecated('Use updateTransaction(MyTransaction tx) instead')
  Future<void> updateTransactionById(
    int id,
    MyTransaction newTransaction,
  ) async {
    // ต้องมี copyWith ใน MyTransaction (ได้เพิ่มไว้แล้วก่อนหน้า)
    await updateTransaction(newTransaction.copyWith(id: id));
  }

  // กระบวนการที่ 6: การ Delete
  Future<void> deleteTransaction(int id) async {
    await _initDatabase();
    if (_database == null) return;

    await _database!.delete(_tableName, where: 'id = ?', whereArgs: [id]);

    await fetchAndSetTransactions();
  }
}
