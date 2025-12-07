import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/category.dart';
import '../models/course.dart';
import '../providers/category_provider.dart';

class CourseListScreen extends StatefulWidget {
  const CourseListScreen({super.key});

  @override
  State<CourseListScreen> createState() => _CourseListScreenState();
}

class _CourseListScreenState extends State<CourseListScreen> {
  String searchQuery = "";
  Category? selectedCategory;

  @override
  Widget build(BuildContext context) {
    final categoryProvider = Provider.of<CategoryProvider>(context);

    // Determine current category from route arguments
    final initialCategory =
        ModalRoute.of(context)!.settings.arguments as Category?;
    if (selectedCategory == null && initialCategory != null) {
      selectedCategory = initialCategory;
    }

    // Filter courses by search and category
    List<Course> filteredCourses = [];
    if (selectedCategory != null) {
      filteredCourses = selectedCategory!.courses.where((course) {
        return course.title.toLowerCase().contains(searchQuery.toLowerCase());
      }).toList();
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(selectedCategory?.name ?? "Courses"),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(100),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Column(
              children: [
                // Search Field
                TextField(
                  decoration: const InputDecoration(
                    hintText: "Search courses...",
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (value) => setState(() => searchQuery = value),
                ),
                const SizedBox(height: 8),
                // Category Dropdown Filter
                DropdownButton<Category>(
                  value: selectedCategory,
                  isExpanded: true,
                  hint: const Text("Select Category"),
                  items: categoryProvider.categories.map((category) {
                    return DropdownMenuItem(
                      value: category,
                      child: Text(category.name),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedCategory = value;
                      searchQuery = ""; // reset search when category changes
                    });
                  },
                ),
              ],
            ),
          ),
        ),
      ),
      body: categoryProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : (filteredCourses.isEmpty)
          ? const Center(
              child: Text(
                "No courses found.\nTap + to add one.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: filteredCourses.length,
              itemBuilder: (context, index) {
                final course = filteredCourses[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    title: Text(
                      course.title,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        decoration: course.isCompleted
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,
                        color: course.isCompleted ? Colors.grey : null,
                      ),
                    ),
                    subtitle: Text(course.description),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Checkbox(
                          value: course.isCompleted,
                          onChanged: (_) {
                            if (selectedCategory != null) {
                              categoryProvider.toggleCourseCompletion(
                                selectedCategory!,
                                course,
                              );
                            }
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.edit),
                          onPressed: () => _showAddOrEditCourseDialog(
                            context,
                            selectedCategory!,
                            course: course,
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () {
                            if (selectedCategory != null) {
                              categoryProvider.removeCourse(
                                selectedCategory!,
                                course,
                              );
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          if (selectedCategory != null) {
            _showAddOrEditCourseDialog(context, selectedCategory!);
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showAddOrEditCourseDialog(
    BuildContext context,
    Category category, {
    Course? course,
  }) {
    final categoryProvider = Provider.of<CategoryProvider>(
      context,
      listen: false,
    );

    final titleController = TextEditingController(text: course?.title ?? "");
    final descController = TextEditingController(
      text: course?.description ?? "",
    );

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(course == null ? "Add Course" : "Edit Course"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(hintText: "Course Title"),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: descController,
              decoration: const InputDecoration(hintText: "Course Description"),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () {
              final title = titleController.text.trim();
              final desc = descController.text.trim();
              if (title.isEmpty) return;

              if (course == null) {
                final newCourse = Course(
                  id: DateTime.now().millisecondsSinceEpoch.toString(),
                  title: title,
                  description: desc,
                  category: category.name,
                  lessons: 1,
                  score: title.length * 1,
                );
                categoryProvider.addCourse(category, newCourse);
              } else {
                categoryProvider.updateCourse(category, course, title, desc);
              }

              Navigator.pop(context);
            },
            child: Text(course == null ? "Add" : "Save"),
          ),
        ],
      ),
    );
  }
}
