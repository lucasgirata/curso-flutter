import 'package:habits/components/adaptative_button.dart';
import 'package:habits/components/adaptative_textfield.dart';
import 'package:habits/models/habit.dart';
import 'package:material_ui/material_ui.dart';

class HabitForm extends StatefulWidget {

  final Habit? habit;
  final void Function(String, String) onSubmit;

  HabitForm({
    required this.onSubmit, 
    this.habit,
  });

  @override
  State<HabitForm> createState() => _HabitFormState();
}

class _HabitFormState extends State<HabitForm> {

  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();

  _submitForm() {
    final title = _titleController.text;
    final description = _descriptionController.text;

    if(title.isEmpty || description.isEmpty) {
      return;
    }

    widget.onSubmit(title, description);
  }

  @override
  void initState() {
    super.initState();

    if(widget.habit != null) {
      _titleController.text = widget.habit!.title;
      _descriptionController.text = widget.habit!.description;
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Card(
        elevation: 2,
        child: Padding(
          padding: EdgeInsetsGeometry.only(
            top: 40,
            right: 30,
            left: 30,
            bottom: MediaQuery.viewInsetsOf(context).bottom + 10,
          ),
          child: Column(
            children: <Widget>[
              Row(
                children: [
                  Text(
                    widget.habit == null 
                    ? 'Novo Hábito'
                    : 'Editar Hábito',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: Theme.of(context).colorScheme.primary
                    ),
                  ),
                ],
              ),
              SizedBox(height: 25),
              AdaptativeTextfield(
                controller: _titleController, 
                onSubmit: (_) => _submitForm(), 
                label: 'Hábito',
                keyboardType: TextInputType.phone,

              ),
              AdaptativeTextfield(
                controller: _descriptionController, 
                onSubmit: (_) => _submitForm(), 
                label: 'Descrição',
                maxLines: 5,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
                    margin: EdgeInsets.only(top: 20),
                    child: AdaptativeButton(
                      label: 'Confirmar', 
                      onPressed: _submitForm
                    ),
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}