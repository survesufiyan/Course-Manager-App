import 'package:hive/hive.dart';
part 'course.g.dart';

@HiveType(typeId: 0)
class Course extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String title;

  @HiveField(2)
  String description;

  @HiveField(3)
  String category;

  @HiveField(4)
  int lessons;

  @HiveField(5)
  int score;

  @HiveField(6)
  bool isCompleted;

  Course({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.lessons,
    required this.score,
    this.isCompleted = false,
  });

  // ➕ Optional factory to create with just title/description for testing
  factory Course.simple({required String title, required String description}) {
    return Course(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      description: description,
      category: "Uncategorized",
      lessons: 1,
      score: title.length * 1,
      isCompleted: false,
    );
  }
}
