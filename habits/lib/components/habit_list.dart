import 'package:material_ui/material_ui.dart';
import 'package:habits/components/habit_item.dart';
import 'package:habits/models/habit.dart';

class HabitList extends StatelessWidget {
  final List<Habit> _habitList;
  final void Function(String) _onDelete;
  final void Function(Habit) _onEdit;
  final void Function(String, bool)? _onComplete;

  HabitList({
    required this._habitList,
    required this._onDelete,
    required this._onEdit,
    this._onComplete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 40),
      child: ListView.builder(
        itemCount: _habitList.length,
        itemBuilder: (context, index) {
          final habit = _habitList[index];
          return HabitItem(habit: habit, onDelete: _onDelete, onComplete: _onComplete, onEdit: _onEdit,);
        },
      ),
    );
  }
}
