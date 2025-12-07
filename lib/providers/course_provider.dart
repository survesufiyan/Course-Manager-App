import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../models/course.dart';

class CourseProvider extends ChangeNotifier {
  final String boxName = "coursesBox";
  List<Course> courses = [];

  Future<void> loadCourses() async {
    final box = await Hive.openBox<Course>(boxName);
    courses = box.values.toList();
    notifyListeners();
  }

  Future<void> addCourse(Course course) async {
    final box = await Hive.openBox<Course>(boxName);
    await box.put(course.id, course);
    courses = box.values.toList();
    notifyListeners();
  }

  Future<void> updateCourse(Course course) async {
    final box = await Hive.openBox<Course>(boxName);
    await box.put(course.id, course);
    courses = box.values.toList();
    notifyListeners();
  }

  Future<void> removeCourse(String id) async {
    final box = await Hive.openBox<Course>(boxName);
    await box.delete(id);
    courses = box.values.toList();
    notifyListeners();
  }

  Future<void> toggleCompletion(Course course) async {
    course.isCompleted = !course.isCompleted;
    updateCourse(course);
  }
}
