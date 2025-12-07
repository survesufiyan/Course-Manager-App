import 'package:hive/hive.dart';
import '../../models/category.dart';

class CategoryLocalDataSource {
  final String boxName = "categoriesBox";

  Future<void> saveCategories(List<Category> categories) async {
    final box = await Hive.openBox(boxName);
    await box.put(
      "categories",
      categories.map((e) => {"id": e.id, "name": e.name}).toList(),
    );
  }

  Future<List<Category>> getCategories() async {
    final box = await Hive.openBox(boxName);
    final data = box.get("categories", defaultValue: []);
    return data
        .map<Category>((e) => Category(id: e['id'], name: e['name']))
        .toList();
  }
}
