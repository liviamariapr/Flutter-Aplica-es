import 'package:flutter/material.dart';
import './questionario.dart';
import './resultado.dart';
main(){

  runApp(PerguntaApp());
}
class _PerguntaAppState extends State<PerguntaApp>{
      var _perguntaSelecionada=0;
      int pontuacaoTotal=0;
      final List<Map<String, Object>> _perguntas= const [ 
        { 'texto': 'Qual seu animal favorito?', 'respostas': [
          { 'texto': 'Cutia', 'nota':2},
          { 'texto': 'Coelho', 'nota':5},
          { 'texto': 'Elefante', 'nota':8},
          {'texto': 'Sapo', 'nota':1},
          ],},
          { 'texto': 'Qual sua cor favorita?', 'respostas': [
          { 'texto': 'Azul', 'nota':10},
          { 'texto': 'Roxo', 'nota':5},
          { 'texto': 'Verde', 'nota':1},
          {'texto': 'Amarelo', 'nota':4},
          ],},
          { 'texto': 'Qual sua comida favorita?', 'respostas': [
          { 'texto': 'Chocolate', 'nota':1},
          { 'texto': 'Feijão', 'nota':10},
          { 'texto': 'Pão', 'nota':3},
          {'texto': 'Café', 'nota':8},
          ],},
          { 'texto': 'Qual tipo de filme favorito?', 'respostas': [
          { 'texto': 'Terror', 'nota':1},
          { 'texto': 'Comédia', 'nota':5},
          { 'texto': 'Romance', 'nota':6},
          {'texto': 'Drama', 'nota':7},
          ],},
        ];

      void  _responder(int pontuacaoTotal){
        if(temPerguntaSelecionada){
        setState((){
               _perguntaSelecionada++;
               pontuacaoTotal+=pontuacaoTotal;
        });
        }
      }
      void reiniciarQuestionario(){
        setState((){
          _perguntaSelecionada=0;
          pontuacaoTotal=0;
        });
      }
      bool get temPerguntaSelecionada{
         return _perguntaSelecionada< _perguntas.length;
      }
       Widget build(BuildContext context){
      List<Map<String,Object>> respostas = temPerguntaSelecionada ?
       _perguntas[_perguntaSelecionada].cast()['respostas'] 
       : [] ;
      
  

        return MaterialApp( 
          
            home: Scaffold(
              appBar: AppBar(
                title: Text('Perguntas Incríveis e Fofas'),
              ),
              body: temPerguntaSelecionada ? Questionario(perguntas: _perguntas, perguntaSelecionada: _perguntaSelecionada, responder: _responder) 
              : Resultado(pontuacaoTotal,reiniciarQuestionario),
        
            ),
      );
      }
}
class PerguntaApp extends StatefulWidget{ 
      _PerguntaAppState createState(){
        return _PerguntaAppState();
      }
      
}
