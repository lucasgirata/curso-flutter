import 'package:expenses/components/adaptative_button.dart';
import 'package:expenses/components/adaptative_date_picker.dart';
import 'package:expenses/components/adaptative_textfield.dart';
import 'package:material_ui/material_ui.dart';

class TransactionForm extends StatefulWidget{

  final void Function(String, double, DateTime) onSubmit;

  TransactionForm(this.onSubmit);

  @override
  State<TransactionForm> createState() => _TransactionFormState();
}

class _TransactionFormState extends State<TransactionForm> {
  final _titleController = TextEditingController();
  final _valueController = TextEditingController();
  DateTime _selectedDate = DateTime.now();

  _submitForm () {
    final title = _titleController.text;
    final value = double.tryParse(_valueController.text) ?? 0.0;

    if(title.isEmpty || value <= 0) {
      return;
    }

    widget.onSubmit(title, value, _selectedDate);
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Card(
        elevation: 5,
        child: Padding(
          padding: EdgeInsets.only(
            top: 10,
            right: 10,
            left: 10,
            bottom: MediaQuery.viewInsetsOf(context).bottom + 10,
          ),
          child: Column(
            children: <Widget>[
              AdaptativeTextfield(
                controller: _titleController, 
                onSubmit: (_) => _submitForm(), 
                label: 'Título',
              ),
              AdaptativeTextfield(
                controller: _valueController, 
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                onSubmit: (_) => _submitForm(), 
                label: 'Valor (R\$)',
              ),
              AdaptativeDatePicker(
                selectedDate: _selectedDate,
                onDateChanged: (newDate) {
                  setState(() {
                    _selectedDate = newDate;
                  });
                },
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
                    margin: EdgeInsets.only(top: 20),
                    child: 
                    AdaptativeButton(
                      label: 'Nova Transação', 
                      onPressed: _submitForm
                    ) 
                  ),
                ],
              ) 
            ],
          ),
        ),
      ),
    );
  }
}