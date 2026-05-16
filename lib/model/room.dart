class Room {
  static const String collectionName = 'room';



String roomId;
String title;
String description;
String categoryId;
Room({required this.roomId, required this.title,required this.description, required this.categoryId});
Room.fromJson(Map<String, dynamic> json):this(
  roomId: json['roomId'] as String,
  title: json['title'] as String,
  description: json['description'] as String,
  categoryId: json['categoryId'] as String,

);
Map<String, dynamic> toJson() {
  return {
    'roomId': roomId,
    'title': title,
    'description': description,
    'categoryId': categoryId
  };
}
}