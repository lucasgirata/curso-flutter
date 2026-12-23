import 'dart:io';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:habits/components/habit_list.dart';
import 'package:material_ui/material_ui.dart';

// Models
import 'models/habit.dart';

void main() => runApp(HabitsApp());

class HabitsApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: MyHomePage(),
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
          titleLarge: TextStyle(
            fontSize: MediaQuery.textScalerOf(context).scale(20),
            fontWeight: FontWeight.w500,
            color: Theme.of(context).colorScheme.onTertiaryFixed,
          ),
          titleMedium: TextStyle(
            fontSize: MediaQuery.textScalerOf(context).scale(15),
          ),
          titleSmall: TextStyle(
            fontSize: MediaQuery.textScalerOf(context).scale(10),
          ),
        ),
      ),
    );
  }
}

class MyHomePage extends StatefulWidget {
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final List<Habit> _habitsList = [
    Habit(id: 'h0', title: 'Dormir 8 horas'),
    Habit(id: 'h1', title: 'Fazer 3 refeições'),
    Habit(id: 'h2', title: 'Ir para a academia'),
  ];

  @override
  Widget build(BuildContext context) {
    return Platform.isIOS
        ? CupertinoPageScaffold(
            navigationBar: CupertinoNavigationBar(
              backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
              automaticBackgroundVisibility: false,
              middle: Text(
                'Meus Hábitos',
                style: TextStyle(
                  color: Colors.white,
                ),
              ),
              trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                GestureDetector(
                  child: Icon(Icons.add),
                )
              ]
            ),
            ),
            child: SafeArea(child: HabitList(habit_list: _habitsList)),
          )
        : Scaffold(
            appBar: AppBar(
              title: Text('Meus Hábitos'),

            ),
            body: SafeArea(
              child: HabitList(
                habit_list: _habitsList
              )
            ),
            floatingActionButton: Platform.isIOS
            ? Container()
            : FloatingActionButton(
              child: Icon(Icons.add),
              onPressed: () {},
            ),
            floatingActionButtonLocation: 
            FloatingActionButtonLocation.centerFloat,
          );
  }
}
