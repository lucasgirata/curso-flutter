import 'dart:io';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';

class AdaptativeDatePicker extends StatelessWidget{

  final DateTime selectedDate;
  final Function (DateTime) onDateChanged;

  AdaptativeDatePicker({
    required this.selectedDate,
    required this.onDateChanged,
  });

  _showDatePicker(BuildContext context) {
    showDatePicker(
      context: context, 
      initialDate: DateTime.now(),
      firstDate: DateTime(2019), 
      lastDate: DateTime.now(),
    ).then((pickedDate) {
      if(pickedDate == null) {
        return;
      }

      onDateChanged(pickedDate);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Platform.isIOS 
    ? Container(
      height: 180,
      child: CupertinoDatePicker(
        mode: CupertinoDatePickerMode.date,
        onDateTimeChanged: onDateChanged,
        initialDateTime: selectedDate,
        minimumDate: DateTime(2019), 
        maximumDate: DateTime.now(),
      ),
    )
    : Container(
      height: 70,
      child: Row(
        children: [
          Expanded(
            child: Text(
              'Data Selecionada: ${DateFormat('dd/MM/y')
              .format(selectedDate)}',
            ),
          ),
          TextButton(
            child: Text(
              'Selecionar data',
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            onPressed: () => _showDatePicker(context), 
            )
        ],
      ),
      );
  }
}