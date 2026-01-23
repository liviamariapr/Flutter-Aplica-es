
import 'package:flutter/material.dart';

class Resultado extends StatelessWidget{
  final int pontuacaoTotal;
  final void Function () quandoReiniciarQuestionario;
  Resultado(this.pontuacaoTotal,this.quandoReiniciarQuestionario);
  String get fraseResultado{
    if(pontuacaoTotal >= 15){
      return 'Parabéns! Você é incrível!';
    } else if (pontuacaoTotal >= 20){
      return 'Muito bom! Você tem ótimos gostos!';
    } else if (pontuacaoTotal >= 30){
      return 'Legal! Você é bem interessante!';
    } else {
      return 'Hmm... Que pena! Tente novamente!';
    }
  }
  Widget build (BuildContext context){
    return Column(
      children: [
        Center( 
                       child: Text(
                        fraseResultado,
                        style: TextStyle(fontSize: 35),
                        textAlign: TextAlign.center,
                      ),
                  ),
                  TextButton(
                  onPressed: quandoReiniciarQuestionario,
                  child: Text(
                    'Reiniciar Questionário?',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.blue,
                    ),
                  ),
                ),
      ],
    );
  }
}