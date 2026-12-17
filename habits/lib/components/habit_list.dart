import 'package:material_ui/material_ui.dart';
import 'package:habits/components/habit_item.dart';
import 'package:habits/models/habit.dart';

class HabitList extends StatelessWidget {
  final List<Habit> _habit_list;

  HabitList({required this._habit_list});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 40),
      child: ListView.builder(
        itemCount: _habit_list.length,
        itemBuilder: (context, index) {
          final habit = _habit_list[index];
          return HabitItem(habit);
        },
      ),
    );
  }
}
