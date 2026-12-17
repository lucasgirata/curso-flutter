import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:habits/models/habit.dart';
import 'package:material_ui/material_ui.dart';

import 'dart:io';

class HabitItem extends StatefulWidget {
  final Habit habit;

  HabitItem(this.habit);

  @override
  State<HabitItem> createState() => _HabitItemState();
}

class _HabitItemState extends State<HabitItem> {
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      color: Theme.of(context).colorScheme.primary,
      margin: EdgeInsets.symmetric(horizontal: 30, vertical: 10),
      child: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      style: Theme.of(context).textTheme.titleLarge,
                      widget.habit.title,
                    ),
                    Text(widget.habit.isCompleted ? 'Completo' : 'Incompleto'),
                  ],
                ),
                Platform.isIOS
                    ? CupertinoSwitch(
                        value: widget.habit.isCompleted,
                        onChanged: (bool value) {
                          setState(() {
                            widget.habit.isCompleted = value;
                          });
                        },
                      )
                    : Switch(
                        value: widget.habit.isCompleted,
                        onChanged: (bool value) {
                          setState(() {
                            widget.habit.isCompleted = value;
                          });
                        },
                      ),
              ],
            ),
            Container(
              margin: EdgeInsets.fromLTRB(0, 10, 0, 0),
              child: TextButton.icon(
                  onPressed: () {},
                  label: Text('Excluir'),
                  icon: Platform.isIOS
                      ? Icon(CupertinoIcons.delete_solid)
                      : Icon(Icons.delete),
                  style: TextButton.styleFrom(
                    foregroundColor: Theme.of(context).colorScheme.error,
              ),
              ),
            ),
                // : IconButton(
                //     onPressed: () {},
                //     icon: Platform.isIOS
                //         ? Icon(CupertinoIcons.delete_solid)
                //         : Icon(Icons.delete),
                //   ),
          ],
        ),
      ),
    );
  }
}
