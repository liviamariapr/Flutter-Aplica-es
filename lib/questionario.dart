import 'package:flutter/material.dart';
import './questao.dart';
import './respostas.dart';
class Questionario extends StatelessWidget{
  final void Function(int) responder;
  final List<Map<String,Object>> perguntas;
  final int perguntaSelecionada;

  Questionario({ required this.perguntas,  required this.perguntaSelecionada, required this.responder});
  
  bool get temPerguntaSelecionada{
         return perguntaSelecionada< perguntas.length;
      }

  Widget build (BuildContext context){
     List<Map<String,Object>> respostas = temPerguntaSelecionada ?
                   perguntas[perguntaSelecionada].cast()['respostas'] as List<Map<String,Object>>
       : [] ;
    return Column( 
                children: [
                  Questao(perguntas[perguntaSelecionada]['texto'].toString()),
                 ...respostas.map((resp) {
                  return Respostas(resp['texto'].toString(),
                  ()=>responder(int.parse(resp['nota'].toString())),
                  );
                 }).toList(),       
              ],
    );
                 }
                 
  
}