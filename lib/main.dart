import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'models/category.dart';
import 'models/course.dart';
import 'providers/category_provider.dart';
import 'screens/home_screen.dart';
import 'screens/course_list_screen.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(CourseAdapter());
  Hive.registerAdapter(CategoryAdapter());
  await Hive.openBox<Category>('categories');

  runApp(
    ChangeNotifierProvider(
      create: (_) => CategoryProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: {
        '/': (_) => const HomeScreen(),
        '/courses': (_) => const CourseListScreen(),
      },
    );
  }
}
