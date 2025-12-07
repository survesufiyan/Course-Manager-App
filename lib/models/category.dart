import 'package:hive/hive.dart';
import 'course.dart';
part 'category.g.dart';

@HiveType(typeId: 1)
class Category extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String name;

  @HiveField(2)
  List<Course> courses;

  Category({required this.id, required this.name, List<Course>? courses})
    : courses = courses ?? [];

  // ➕ Factory to create Category from JSON
  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id:
          json['id']?.toString() ??
          DateTime.now().millisecondsSinceEpoch.toString(),
      name: json['name'] ?? 'Unknown',
      courses: [], // API does not send courses
    );
  }

  // Optional: toJson if needed
  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name};
  }
}
