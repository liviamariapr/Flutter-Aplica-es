
import 'package:flutter/material.dart';

class Resultado extends StatelessWidget{
  final int pontuacaoTotal;
  final void Function () quandoReiniciarQuestionario;
  Resultado(this.pontuacaoTotal,this.quandoReiniciarQuestionario);
  String get fraseResultado{
    if(pontuacaoTotal < 8){
      return 'Parabéns! Você é incrível!';
    } else if (pontuacaoTotal <12){
      return 'Muito bom! Você tem ótimos gostos!';
    } else if (pontuacaoTotal <20){
      return 'Legal! Você é bem interessante!';
    } else {
      return 'Hmm... Que pena! Tente novamente!';
    }
  }
  Widget build (BuildContext context){
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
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
                      color: const Color.fromARGB(255, 33, 243, 79),
                    ),
                  ),
                ),
      ],
    );
  }
}