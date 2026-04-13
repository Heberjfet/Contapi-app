import 'package:sqflite/sqflite.dart' hide Transaction;
import 'package:path/path.dart';
import '../models/category.dart';
import '../models/transaction.dart';
import '../models/budget.dart';
import '../models/savings_entry.dart';

class DatabaseService {
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'contapi.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        // Create categories table
        await db.execute('''
          CREATE TABLE categories (
            id TEXT PRIMARY KEY,
            name TEXT NOT NULL,
            emoji TEXT NOT NULL,
            color_background TEXT NOT NULL,
            color_text TEXT NOT NULL,
            is_default INTEGER NOT NULL,
            is_income_category INTEGER NOT NULL
          )
        ''');

        // Create transactions table
        await db.execute('''
          CREATE TABLE transactions (
            id TEXT PRIMARY KEY,
            type TEXT NOT NULL,
            amount REAL NOT NULL,
            category_id TEXT NOT NULL,
            description TEXT,
            date TEXT NOT NULL,
            created_at TEXT NOT NULL,
            FOREIGN KEY (category_id) REFERENCES categories (id)
          )
        ''');

        // Create budgets table
        await db.execute('''
          CREATE TABLE budgets (
            id TEXT PRIMARY KEY,
            category_id TEXT NOT NULL,
            monthly_limit REAL NOT NULL,
            month INTEGER NOT NULL,
            year INTEGER NOT NULL,
            FOREIGN KEY (category_id) REFERENCES categories (id),
            UNIQUE (category_id, month, year)
          )
        ''');

        // Create savings entries table
        await db.execute('''
          CREATE TABLE savings_entries (
            id TEXT PRIMARY KEY,
            amount REAL NOT NULL,
            description TEXT,
            date TEXT NOT NULL,
            created_at TEXT NOT NULL
          )
        ''');

        // Insert default categories
        for (final category in DefaultCategories.all) {
          await db.insert('categories', category.toMap());
        }
      },
    );
  }

  // Transaction methods
  Future<int> insertTransaction(Transaction transaction) async {
    final db = await database;
    return await db.insert('transactions', transaction.toMap());
  }

  Future<List<Transaction>> getTransactions({int? month, int? year}) async {
    final db = await database;
    String? whereClause;
    List<dynamic> whereArgs = [];

    if (month != null && year != null) {
      whereClause = "strftime('%m', date) = ? AND strftime('%Y', date) = ?";
      whereArgs = [month.toString().padLeft(2, '0'), year.toString()];
    }

    final maps = await db.query(
      'transactions',
      where: whereClause,
      whereArgs: whereArgs,
      orderBy: 'date DESC',
    );

    return maps.map((map) => Transaction.fromMap(map)).toList();
  }

  Future<int> updateTransaction(Transaction transaction) async {
    final db = await database;
    return await db.update(
      'transactions',
      transaction.toMap(),
      where: 'id = ?',
      whereArgs: [transaction.id],
    );
  }

  Future<int> deleteTransaction(String id) async {
    final db = await database;
    return await db.delete(
      'transactions',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<double> getTotalByCategory(String categoryId, int month, int year) async {
    final db = await database;
    final result = await db.rawQuery('''
      SELECT SUM(amount) as total FROM transactions
      WHERE category_id = ?
      AND strftime('%m', date) = ?
      AND strftime('%Y', date) = ?
    ''', [categoryId, month.toString().padLeft(2, '0'), year.toString()]);

    return (result.first['total'] as num?)?.toDouble() ?? 0.0;
  }

  // Budget methods
  Future<int> insertBudget(Budget budget) async {
    final db = await database;
    return await db.insert(
      'budgets',
      budget.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<Budget>> getBudgets({int? month, int? year}) async {
    final db = await database;
    String? whereClause;
    List<dynamic> whereArgs = [];

    if (month != null && year != null) {
      whereClause = 'month = ? AND year = ?';
      whereArgs = [month, year];
    }

    final maps = await db.query(
      'budgets',
      where: whereClause,
      whereArgs: whereArgs,
    );

    return maps.map((map) => Budget.fromMap(map)).toList();
  }

  Future<int> updateBudget(Budget budget) async {
    final db = await database;
    return await db.update(
      'budgets',
      budget.toMap(),
      where: 'id = ?',
      whereArgs: [budget.id],
    );
  }

  Future<int> deleteBudget(String id) async {
    final db = await database;
    return await db.delete(
      'budgets',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Savings methods
  Future<int> insertSavingsEntry(SavingsEntry entry) async {
    final db = await database;
    return await db.insert('savings_entries', entry.toMap());
  }

  Future<List<SavingsEntry>> getSavingsEntries() async {
    final db = await database;
    final maps = await db.query(
      'savings_entries',
      orderBy: 'date DESC',
    );
    return maps.map((map) => SavingsEntry.fromMap(map)).toList();
  }

  Future<int> deleteSavingsEntry(String id) async {
    final db = await database;
    return await db.delete(
      'savings_entries',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<double> getTotalSavings() async {
    final db = await database;
    final result = await db.rawQuery(
      'SELECT SUM(amount) as total FROM savings_entries',
    );
    return (result.first['total'] as num?)?.toDouble() ?? 0.0;
  }

  // Category methods
  Future<List<Category>> getCategories() async {
    final db = await database;
    final maps = await db.query('categories');
    return maps.map((map) => Category.fromMap(map)).toList();
  }
}
