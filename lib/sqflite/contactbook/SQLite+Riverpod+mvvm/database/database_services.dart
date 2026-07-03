import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../models/contact.dart';

class DatabaseService {
  // Singleton instance
  static final DatabaseService _instance = DatabaseService._internal();

  DatabaseService._internal();

  factory DatabaseService() {
    return _instance;
  }

  static Database? _database;

  // Get database instance
  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }

    _database = await _initDatabase();

    return _database!;
  }

  // Initialize database
  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'contacts_database.db');

    return await openDatabase(
      path,
      version: 1,

      onCreate: _createTables,

      onOpen: (db) {
        print('Database opened');
      },
    );
  }

  // Create tables
  Future<void> _createTables(Database db, int version) async {
    await db.execute('''
    CREATE TABLE contacts (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      name TEXT NOT NULL,
      phone TEXT NOT NULL,
      icon TEXT NOT NULL,
      createdAt TEXT NOT NULL
    )
  ''');

    print('Contacts table created');
  }

  // CREATE
  // CREATE
  Future<int> insertContact(Contact contact) async {
    final db = await database;

    Map<String, dynamic> contactMap = contact.toMap();

    if (contactMap['id'] == null) {
      contactMap.remove('id');
    }

    int id = await db.insert(
      'contacts',
      contactMap,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );

    print('Contact inserted with id: $id');

    return id;
  }
}
