import 'package:course_manager_app/data/remote/category_remote_datasource.dart';

import '../../models/category.dart';
import 'package:hive/hive.dart';

class CategoryRepository {
  final CategoryRemoteDataSource remoteDataSource = CategoryRemoteDataSource();
  final Box<Category> categoryBox = Hive.box<Category>('categories');

  /// Fetch categories from API, fallback to Hive if offline
  Future<List<Category>> getCategories() async {
    try {
      final categoriesFromApi = await remoteDataSource.fetchCategories();

      // Save/update Hive storage
      for (var cat in categoriesFromApi) {
        // If category with same id exists, update it
        final existing = categoryBox.values.firstWhere(
          (e) => e.id == cat.id,
          orElse: () => cat,
        );

        if (existing.key != null) {
          existing.name = cat.name; // update name if needed
          existing.save();
        } else {
          categoryBox.add(cat);
        }
      }

      // Return latest list from Hive
      return categoryBox.values.toList();
    } catch (e) {
      // Fallback: return local categories
      return categoryBox.values.toList();
    }
  }

  /// Add new category manually
  Future<void> addCategory(String name) async {
    final category = Category(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name,
    );
    await categoryBox.add(category);
  }
}
