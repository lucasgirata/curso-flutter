import 'dart:io';
import 'dart:math';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:habits/components/habit_form.dart';
import 'package:habits/components/habit_list.dart';
import 'package:material_ui/material_ui.dart';

// Models
import 'package:habits/models/habit.dart';

class HabitsPage extends StatefulWidget {
  @override
  State<HabitsPage> createState() => _HabitsPageState();
}

class _HabitsPageState extends State<HabitsPage> {
  final List<Habit> _habitsList = [
    Habit(
      id: Random().nextDouble().toString(), 
      title: 'Comer', 
      description: 'Fazer 5 refeições baixas em caloria todo dia',
    ),
    Habit(
      id: Random().nextDouble().toString(), 
      title: 'Academia', 
      description: 'Ir para a academia no minimo 3 vezes na semana',
    ),
    Habit(
      id: Random().nextDouble().toString(), 
      title: 'Praia', 
      description: 'Ficar na praia das 8 às 12 todo dia da semana',
    ),
  ];

  void _openModal({Habit? habit}) {
    showModalBottomSheet(
      context: context, 
      builder: (_) => HabitForm(
        onSubmit: (title, description) {
          if (habit == null) {
            _addHabit(title, description);
          } else {
            _editHabit(habit.id, title, description);
          }
        },
        habit: habit,
      ),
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

  _editHabit(String id, String title, String description) {
    setState(() {
      final habit = _habitsList.firstWhere(
        (habit) => habit.id == id,
      );

      habit.title = title;
      habit.description = description;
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
        ? CupertinoTabScaffold(
          tabBar: CupertinoTabBar(
            height: 60,
            iconSize: 30,
            items: [
              BottomNavigationBarItem(
                backgroundColor: Theme.of(context).colorScheme.secondary,
                icon: Icon(CupertinoIcons.check_mark_circled_solid),
                label: 'Hábitos',
              ),
              BottomNavigationBarItem(
                backgroundColor: Theme.of(context).colorScheme.primary,
                icon: Icon(CupertinoIcons.calendar),
                label: 'Progresso',
              ),
            ],
          ), 
          tabBuilder: (context, index) {
            switch (index) {
              case 0: 
              return CupertinoPageScaffold(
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
                    onTap: () => _openModal(),
                  )
                ]
              ),
              ),
              child: SafeArea(
                child: Stack(
                  children: [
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
                      onEdit: (habit) => _openModal(habit: habit),
                    ),
                    Positioned(
                    bottom: 20,
                    right: 20,
                    child: CupertinoButton.filled(
                      child: Icon(
                        CupertinoIcons.add, 
                      ), 
                      onPressed: () => _openModal(),
                    )
                  )
                  ],
                )
              ),
            );

            case 1:
            return CupertinoPageScaffold(
              navigationBar: CupertinoNavigationBar(
                middle: Text('Progresso'),
              ),
              child: SafeArea(
                child: Center(
                  child: Text('Página de Progresso'),
                )
              )  
            );

            default: 
            return CupertinoPageScaffold(
              child: Center(
                child: Text('Página não encontrada'),
              )
            );
          }
        }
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
                  onPressed: () => _openModal(), 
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
                onEdit: (habit) => _openModal(habit: habit),
              ),
            ),
            floatingActionButton: FloatingActionButton(
              backgroundColor: Theme.of(context).colorScheme.primary,
              child: Icon(
                Icons.add,
                color: Theme.of(context).colorScheme.secondary,
              ),
              onPressed: () => _openModal(),
            ),
            floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
            bottomNavigationBar: BottomNavigationBar(
              items: [
                BottomNavigationBarItem(
                  backgroundColor: Theme.of(context).colorScheme.secondary,
                  icon: Icon(Icons.event_repeat_rounded),
                  label: 'Hábitos',
                ),
                BottomNavigationBarItem(
                  backgroundColor: Theme.of(context).colorScheme.secondary,
                  icon: Icon(Icons.event_busy_rounded),
                  label: 'Progresso',
                )
              ]
            ),
          );
  }
}
