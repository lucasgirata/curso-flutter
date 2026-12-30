import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:habits/models/habit.dart';
import 'package:material_ui/material_ui.dart';

import 'dart:io';

class HabitItem extends StatefulWidget {
  final Habit habit;
  final void Function(String) onDelete;
  final void Function(String, bool)? onComplete;
  final void Function(Habit) onEdit;

  HabitItem({
    required this.habit,
    required this.onDelete,
    required this.onEdit,
    this.onComplete,
  });

  @override
  State<HabitItem> createState() => _HabitItemState();
}

class _HabitItemState extends State<HabitItem> {

  Future<void> _confirmDelete() async {
    final bool? confirm = Platform.isIOS
    ? await showCupertinoDialog<bool>(
      context: context, 
      builder: (context) => CupertinoAlertDialog(
        title: Text('Confirmar exclusão'),
        content: Text('Deseja excluir esse hábito?'),
        actions: [
          TextButton(
            child: Text(
              'Não',
              style: TextStyle(
                color: Theme.of(context).colorScheme.error,
              ),
            ),
            onPressed: () => Navigator.of(context).pop(false),
          ),
          TextButton(
            child: Text('Sim'),
            onPressed: () {
              Navigator.of(context).pop(true);
              widget.onDelete(widget.habit.id);
            }
          )
        ],
      )
    )
    : await showDialog<bool>(
      context: context, 
      builder: (context) => AlertDialog(
        title: Text('Confirmar exclusão'),
        content: Text('Deseja excluir esse hábito?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(
              'Não',
              style: TextStyle(
                color: Theme.of(context).colorScheme.error,
              ),
            ),
          ),
          TextButton(
            child: Text('Sim'),
            onPressed: () {
              Navigator.of(context).pop(true);
              widget.onDelete(widget.habit.id);
            }
          )
        ],
      )
    );

    if(confirm == true) {
      widget.onDelete(widget.habit.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Card(
        elevation: 2,
        margin: EdgeInsets.symmetric(horizontal: 30, vertical: 10),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15)
        ),
        child: Padding(
          padding: const EdgeInsets.all(30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          style: Theme.of(context).textTheme.titleLarge,
                          widget.habit.title,
                        ),
                        SizedBox(height: 10),
                        Text(widget.habit.description),
                        SizedBox(height: 20),
                        widget.habit.isCompleted
                        ? Row(
                          children: [
                            Text(
                              'Status: ',
                              style: TextStyle(
                                color: Theme.of(context).colorScheme.primary
                              ),
                            ),
                            Text(
                              'Completo',
                              style: TextStyle(
                                color: Colors.black
                              ),
                            ),
                          ],
                        )
                        : Row(
                          children: [
                            Text(
                              'Status: ',
                              style: TextStyle(
                                color: Theme.of(context).colorScheme.primary
                              ),
                            ),
                            Text(
                              'Incompleto',
                              style: TextStyle(
                                color: Colors.black45
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                  Platform.isIOS
                      ? CupertinoSwitch(
                          value: widget.habit.isCompleted,
                          onChanged: (bool value) => widget.onComplete?.call(widget.habit.id, value)
                        )
                      : Switch(
                          value: widget.habit.isCompleted,
                          onChanged: (bool value) => widget.onComplete?.call(widget.habit.id, value)
                        ),
                ],
              ),
              Container(
                margin: EdgeInsets.fromLTRB(0, 10, 0, 0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children:[ 
                    TextButton.icon(
                      onPressed: () => widget.onEdit(widget.habit),
                      label: Text('Editar'),
                      icon: Platform.isIOS
                          ? Icon(CupertinoIcons.pen)
                          : Icon(Icons.edit),
                      style: TextButton.styleFrom(
                        foregroundColor: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                    TextButton.icon(
                      onPressed: _confirmDelete,
                      label: Text('Excluir'),
                      icon: Platform.isIOS
                          ? Icon(CupertinoIcons.delete_solid)
                          : Icon(Icons.delete),
                      style: TextButton.styleFrom(
                        foregroundColor: const Color.fromARGB(255, 85, 80, 90)
                      ),
                    ),
                  ]
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
