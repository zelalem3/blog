import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/blog_post.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('blogs.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);
    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future<void> _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE blogs(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        content TEXT NOT NULL,
        author TEXT NOT NULL,
        timestamp TEXT NOT NULL
      )
    ''');
  }

  Future<int> insertBlog(BlogPost blog) async {
    final db = await instance.database;
    return await db.insert('blogs', blog.toMap());
  }

  Future<List<BlogPost>> fetchBlogs() async {
    final db = await instance.database;
    final result = await db.query('blogs', orderBy: 'timestamp DESC');
    return result.map((map) => BlogPost.fromMap(map)).toList();
  }

  Future<int> updateBlog(BlogPost blog) async {
    final db = await instance.database;
    return await db.update(
      'blogs',
      blog.toMap(),
      where: 'id = ?',
      whereArgs: [blog.id],
    );
  }

  Future<int> deleteBlog(int id) async {
    final db = await instance.database;
    return await db.delete('blogs', where: 'id = ?', whereArgs: [id]);
  }

  Future close() async {
    final db = await instance.database;
    db.close();
  }
}
