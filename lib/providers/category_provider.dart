import 'package:flutter/material.dart';
import '../data/repositories/category_repository.dart';
import '../models/category.dart';
import '../models/course.dart';

class CategoryProvider extends ChangeNotifier {
  final CategoryRepository repository = CategoryRepository();

  List<Category> categories = [];
  bool isLoading = false;
  String? error;

  CategoryProvider() {
    loadCategories();
  }

  Future<void> loadCategories() async {
    isLoading = true;
    notifyListeners();

    try {
      categories = await repository.getCategories();
      error = null;
    } catch (e) {
      error = "Failed to load categories";
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  void addCategory(String name) {
    repository.addCategory(name);
    loadCategories(); // reload after adding
  }

  // Course methods
  void addCourse(Category category, Course course) {
    category.courses.add(course);
    category.save();
    notifyListeners();
  }

  void updateCourse(
    Category category,
    Course course,
    String title,
    String desc,
  ) {
    final index = category.courses.indexOf(course);
    if (index != -1) {
      category.courses[index].title = title;
      category.courses[index].description = desc;
      category.save();
      notifyListeners();
    }
  }

  void removeCourse(Category category, Course course) {
    category.courses.remove(course);
    category.save();
    notifyListeners();
  }

  void toggleCourseCompletion(Category category, Course course) {
    final index = category.courses.indexOf(course);
    if (index != -1) {
      category.courses[index].isCompleted =
          !category.courses[index].isCompleted;
      category.save();
      notifyListeners();
    }
  }
}
