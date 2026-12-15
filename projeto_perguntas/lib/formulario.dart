import 'questao.dart';
import 'resposta.dart';
import 'package:flutter/material.dart';

class Formulario extends StatelessWidget {

  final int perguntaSelecionada;
  final List<Map<String, Object>> perguntas; 
  final void Function(int) responder;

  Formulario(
    {
      required this.perguntaSelecionada, 
      required this.perguntas, 
      required this.responder
    }
  );

  bool get existePergunta {
    return perguntaSelecionada < perguntas.length;
  }

  @override
  Widget build(BuildContext context) {
    List<Map<String, Object>> respostas = existePergunta 
    ? perguntas[perguntaSelecionada].cast()['respostas']
    : [];

    

    return Column(
      children: [
        Questao(perguntas[perguntaSelecionada]['texto'].toString()),
        ...respostas.map((resp) {
          return Resposta(
            resp['text'].toString(), 
            () => responder(int.parse(resp['score'].toString())),
           ); 
        }).toList(),
      ],
    );
  }
}