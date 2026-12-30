import 'package:habits/pages/stats.dart';
import 'package:habits/utils/app_routes.dart';
import 'package:material_ui/material_ui.dart';
import 'pages/habits_page.dart';

void main() => runApp(HabitsApp());

class HabitsApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HabitsPage(),
      theme: ThemeData(
        useMaterial3: false,
        appBarTheme: AppBarTheme(
          titleTextStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
        ),
        colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.deepPurple,
            primary: Colors.deepPurple,
            secondary: const Color.fromARGB(255, 209, 185, 249),
            error: const Color.fromARGB(255, 189, 37, 26),
          ),
          textTheme: ThemeData.light().textTheme.copyWith(
            titleLarge: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w500,
            ),
            titleMedium: const TextStyle(fontSize: 15),
            titleSmall: const TextStyle(fontSize: 10),
          ),
      ),
      routes: {
        AppRoutes.HABITS: (context) => HabitsPage(),
        AppRoutes.STATS: (context) => StatsPage(),
      },
      debugShowCheckedModeBanner: false,
    );
  }
}