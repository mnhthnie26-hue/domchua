import '../models/room_model.dart';
import 'database_helper.dart';

class UserService {
  static List<Room> savedRooms = [];
  static List<Room> historyRooms = [];

  // HÀM MỚI: Tải dữ liệu từ SQLite lên khi mở App
  static Future<void> loadDataFromDatabase() async {
    final savedIds = await DatabaseHelper.instance.getSavedRoomIds();
    final historyIds = await DatabaseHelper.instance.getHistoryRoomIds();

    // Map các ID lấy từ DB với dữ liệu phòng thật trong dummyData
    savedRooms = Room.dummyData.where((room) => savedIds.contains(room.id)).toList();
    historyRooms = Room.dummyData.where((room) => historyIds.contains(room.id)).toList();
  }

  // Cập nhật hàm Lưu/Bỏ lưu
  static Future<void> toggleSaveRoom(Room room) async {
    if (savedRooms.contains(room)) {
      savedRooms.remove(room);
      await DatabaseHelper.instance.removeSavedRoom(room.id); // Xóa khỏi DB
    } else {
      savedRooms.add(room);
      await DatabaseHelper.instance.addSavedRoom(room.id); // Thêm vào DB
    }
  }

  // Cập nhật hàm Thêm vào Lịch sử
  static Future<void> addToHistory(Room room) async {
    if (!historyRooms.contains(room)) {
      historyRooms.insert(0, room); 
      await DatabaseHelper.instance.addHistoryRoom(room.id); // Thêm vào DB
    }
  }
}