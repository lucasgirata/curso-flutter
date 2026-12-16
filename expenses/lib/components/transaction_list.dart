import 'package:flutter/material.dart';
import '../models/transaction.dart';
import 'package:intl/intl.dart';

class TransactionList extends StatelessWidget {
  final List<Transaction> transactions;
  final void Function(String) onRemove;

  TransactionList(this.transactions, this.onRemove);

  @override
  Widget build(BuildContext context) {
    return transactions.isEmpty 
    ? LayoutBuilder(
      builder: (ctx, constraints) => 
        Column(children: <Widget>[
          SizedBox(height: 20),
          Text(
            'Nenhuma Transação Cadastrada',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          SizedBox(height: 20),
          Container(
            height: constraints.maxHeight * 0.6,
            child: Image.asset(
              'assets/images/waiting.png',
              fit: BoxFit.cover,
            ),
          )
        ],),
      ) 
    : ListView.builder(
      itemCount: transactions.length,
      itemBuilder: (ctx, index) {
        final tr = transactions[index];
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
      },
    );
  }
}