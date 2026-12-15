import 'package:material_ui/material_ui.dart';
import './resultado.dart';
import './formulario.dart';

main() => runApp(PerguntaApp());

class _PerguntaAppState extends State<PerguntaApp>{

  var _perguntaSelecionada = 0;
  var _totalScore = 0;
  final _perguntas = const [

      {
        'texto': 'Qual é sua cor favorita?',
        'respostas': [
          {'text': 'Preto', 'score': 10}, 
          {'text': 'Vermelho', 'score': 5}, 
          {'text': 'Verde', 'score': 3}, 
          {'text': 'Branco', 'score': 1},
          ]
      },
      {
        'texto': 'Qual é seu animal favorito?',
        'respostas': [
          {'text': 'Coelho', 'score': 10}, 
          {'text': 'Cobra', 'score': 5}, 
          {'text': 'Elefante', 'score': 3}, 
          {'text': 'Leão', 'score': 1},
        ]
      },
      {
        'texto': 'Qual seu instrutor favorito?',
        'respostas': [
          {'text': 'Leo', 'score': 10}, 
          {'text': 'Maria', 'score': 5}, 
          {'text': 'João', 'score': 3}, 
          {'text': 'Pedro', 'score': 1},
        ]
      },
    ];
  
  void _responder(int score) {
    if(existePergunta) {
      setState(() {
        _perguntaSelecionada++;
        _totalScore += score;
      });
    }
  }

  void _reiniciarFormulario() {
    setState(() {
      _perguntaSelecionada = 0;
      _totalScore = 0;
    });
  }

  bool get existePergunta {
    return _perguntaSelecionada < _perguntas.length;
  }

  @override
  Widget build (BuildContext context) {

    // for(var textoResp in respostas) {
    //   widgets.add(Resposta(textoResp, _responder));
    // }

    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('Perguntas'),
        ),
        body: existePergunta ? Formulario(
          perguntaSelecionada: _perguntaSelecionada, 
          perguntas: _perguntas,
          responder: _responder,
        ) : Resultado(_totalScore, _reiniciarFormulario)
      ),
    );
  }
}

class PerguntaApp extends StatefulWidget {
  _PerguntaAppState createState() {
    return _PerguntaAppState();
  }
}