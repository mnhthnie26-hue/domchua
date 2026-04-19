class Room {
  final String id;
  final String title;
  final String address;
  final double price;
  final double area;
  final String description;
  final List<String> utilities;

  Room({
    required this.id, required this.title, required this.address,
    required this.price, required this.area, required this.description,
    required this.utilities,
  });

  static List<Room> dummyData = [
    Room(
      id: '1', title: 'Phòng trọ ban công, gần ĐH Công Thương',
      address: 'Chế Lan Viên, Tây Thạnh, Tân Phú', price: 3500000, area: 25,
      description: 'Phòng mới xây, sạch sẽ, giờ giấc tự do, có gác lửng rộng rãi.',
      utilities: ['Wifi', 'Máy lạnh', 'Gác lửng', 'Máy giặt'],
    ),
    Room(
      id: '2', title: 'Căn hộ dịch vụ full nội thất',
      address: 'Vườn Lài, Phú Thọ Hòa, Tân Phú', price: 5200000, area: 30,
      description: 'Đầy đủ nội thất cao cấp, chỉ việc xách vali vào ở.',
      utilities: ['Tủ lạnh', 'Bếp riêng', 'Thang máy', 'Khóa vân tay'],
    ),
    Room(
      id: '3', title: 'Phòng trọ giá rẻ cho sinh viên',
      address: 'Lê Trọng Tấn, Tây Thạnh, Tân Phú', price: 2000000, area: 15,
      description: 'Phòng nhỏ gọn, chung chủ, an ninh đảm bảo.',
      utilities: ['Wifi', 'Nhà xe', 'Camera'],
    ),
  ];
}