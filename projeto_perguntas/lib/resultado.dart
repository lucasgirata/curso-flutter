import 'package:flutter/material.dart';

class Resultado extends StatelessWidget {

  final int score;
  final void Function() reiniciarFormulario;

  Resultado(this.score, this.reiniciarFormulario);

  String get resultPhrase {
    if(score < 8) {
      return 'Parabéns!';
    } else if (score < 12) {
      return 'Você é bom!';
    } else if (score < 16) {
      return 'Impressionante!';
    } else {
      return 'Nível Deus';
    }
  }

  @override
  Widget build(BuildContext context) {
    return 
    Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Center(
          child: 
            Text(
              resultPhrase,
              style: TextStyle(fontSize: 28),
            ),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            foregroundColor: Colors.blue,
          ),
          child: Text(
            'Reiniciar?', 
            style: TextStyle(fontSize: 18)),
          onPressed: reiniciarFormulario,
        )
      ],
    );
  }
}