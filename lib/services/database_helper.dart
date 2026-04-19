import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  // Tạo Singleton (Chỉ có 1 bản thể duy nhất trong toàn App)
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('room_app.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    // Mở database, nếu chưa có thì gọi _createDB
    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future _createDB(Database db, int version) async {
    // Tạo bảng Lưu phòng (Chỉ cần lưu ID của phòng)
    await db.execute('''
      CREATE TABLE saved_rooms (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        roomId TEXT NOT NULL UNIQUE
      )
    ''');

    // Tạo bảng Lịch sử (Lưu ID phòng)
    await db.execute('''
      CREATE TABLE history_rooms (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        roomId TEXT NOT NULL UNIQUE
      )
    ''');
  }

  // --- CÁC HÀM THAO TÁC VỚI BẢNG LƯU PHÒNG ---
  Future<void> addSavedRoom(String roomId) async {
    final db = await instance.database;
    await db.insert('saved_rooms', {'roomId': roomId}, conflictAlgorithm: ConflictAlgorithm.ignore);
  }

  Future<void> removeSavedRoom(String roomId) async {
    final db = await instance.database;
    await db.delete('saved_rooms', where: 'roomId = ?', whereArgs: [roomId]);
  }

  Future<List<String>> getSavedRoomIds() async {
    final db = await instance.database;
    final result = await db.query('saved_rooms');
    return result.map((json) => json['roomId'] as String).toList();
  }

  // --- CÁC HÀM THAO TÁC VỚI BẢNG LỊCH SỬ ---
  Future<void> addHistoryRoom(String roomId) async {
    final db = await instance.database;
    // Bỏ qua nếu đã có trong lịch sử để tránh trùng lặp
    await db.insert('history_rooms', {'roomId': roomId}, conflictAlgorithm: ConflictAlgorithm.ignore);
  }

  Future<List<String>> getHistoryRoomIds() async {
    final db = await instance.database;
    final result = await db.query('history_rooms');
    return result.map((json) => json['roomId'] as String).toList();
  }
}