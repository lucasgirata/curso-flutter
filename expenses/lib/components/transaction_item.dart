import 'package:material_ui/material_ui.dart';
import '../models/transaction.dart';
import 'package:intl/intl.dart';

class Transaction_item extends StatelessWidget {
  final Transaction tr;
  final void Function(String) onRemove;
  
  const new({
    super.key,
    required this.tr,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: EdgeInsets.symmetric(
        vertical: 8,
        horizontal: 24,
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Theme.of(context).colorScheme.primary,
          radius: 30,
          child: Padding(
            padding: const EdgeInsets.all(6.0),
            child: FittedBox(
              child: Text(
                'R\$${tr.value}',
                style: TextStyle(
                  color: Colors.white
                ),
              ),
            ),
          ),
        ),
        title: Text(
          tr.title,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        subtitle: Text(
          DateFormat('dd/MM/y').format(tr.date)
        ),
        trailing: MediaQuery.of(context).size.width > 480 ? 
          TextButton.icon(
            icon: Icon(Icons.delete),
            label: Text('Excluir'),
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(context).colorScheme.error
            ),
            onPressed: () => onRemove(tr.id),
          )
        : IconButton(
          icon: Icon(Icons.delete),
          color: Theme.of(context).colorScheme.error,
          onPressed: () => onRemove(tr.id), 
        ),
      ),
    );
  }
}