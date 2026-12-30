import 'dart:io';
import 'dart:math';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:habits/components/habit_form.dart';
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
            titleLarge: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w500,
            ),
            titleMedium: const TextStyle(fontSize: 15),
            titleSmall: const TextStyle(fontSize: 10),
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
  final List<Habit> _habitsList = [];

  _openModal(BuildContext context) {
    showModalBottomSheet(
      context: context, 
      builder: (_) {
        return HabitForm(_addHabit);
      },
    );
  }

  _addHabit(String title, String description) {
    final newHabit = Habit(
      id: Random().nextDouble().toString(),
      title: title,
      description: description,
    );

    setState(() {
      _habitsList.add(newHabit);
    });

    Navigator.of(context).pop();
  }

  _deleteHabit(String id) {
    setState(() {
      _habitsList.removeWhere((habit) => habit.id == id);
    });
  }

  _toggleHabit(String id, bool value) {
    setState(() {
      final habit = _habitsList.firstWhere(
        (habit) => habit.id == id,
      );

      habit.isCompleted = value;
    });
  }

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
                  color: Theme.of(context).colorScheme.secondary,
                ),
              ),
              trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                GestureDetector(
                  child: Icon(
                    Icons.add, 
                    color: Theme.of(context).colorScheme.secondary,
                  ),
                  onTap: () => _openModal(context),
                )
              ]
            ),
            ),
            child: SafeArea(
              child: 
              _habitsList.isEmpty
              ? Center(
                child: Text(
                  'Nenhum hábito registrado',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              )
              : HabitList(
                habitList: _habitsList, 
                onDelete: _deleteHabit,
                onComplete: _toggleHabit,
              )
            ),
          )
        : Scaffold(
            appBar: AppBar(
              title: Text(
                'Meus Hábitos',
                style: TextStyle(
                  color: Theme.of(context).colorScheme.secondary
                ),
              ),
              actions: [
                IconButton(
                  icon: Icon(
                    Icons.add,
                    color: Theme.of(context).colorScheme.secondary,
                  ),
                  onPressed: () => _openModal(context), 
                ),
              ],
            ),
            body: SafeArea(
              child: _habitsList.isEmpty 
              ? Center(
                child: Text('Nenhum hábito adicionado!'),
              )
              : HabitList(
                habitList: _habitsList,
                onDelete: _deleteHabit,
                onComplete: _toggleHabit,
              ),
            ),
            floatingActionButton: Platform.isIOS
            ? Container()
            : FloatingActionButton(
              backgroundColor: Theme.of(context).colorScheme.primary,
              child: Icon(
                Icons.add,
                color: Theme.of(context).colorScheme.secondary,
              ),
              onPressed: () => _openModal(context),
            ),
            floatingActionButtonLocation: 
            FloatingActionButtonLocation.centerFloat,
          );
  }
}
