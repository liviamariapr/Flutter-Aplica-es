import 'package:flutter/material.dart';
import './questao.dart';
import './respostas.dart';
main(){

  runApp(PerguntaApp());
}
class _PerguntaAppState extends State<PerguntaApp>{
      var _ap=0;
      final List<Map<String, Object>> _perguntas= const [ { 'texto': 'Qual seu animal favorito?', 'respostas': ['Cutia','Coelho',' Cachorro','Gato'],},{'texto':'Qual sua comida favorita?' , 'respostas': ['Chocolate','Feijao','Pao','Cafe'],},];

      void  _responder(){
        if(temPerguntaSelecionada){
        setState((){
               _ap++;
        });
        }
      }
      bool get temPerguntaSelecionada{
         return _ap < _perguntas.length;
      }
       Widget build(BuildContext context){
      List<String> respostas = temPerguntaSelecionada ?
       _perguntas[_ap].cast()['respostas'] 
       : [] ;
      
  

        return MaterialApp( 
          
            home: Scaffold(
              appBar: AppBar(
                title: Text('Perguntas Incriveis e Fofas'),
              ),
              body: temPerguntaSelecionada ? Column( 
                children: [
                  Questao(_perguntas[_ap]['texto'].toString()),
                 ...respostas.map((t)=>Respostas(t,_responder)).toList(),
                ],
              ) : Center(
                  child: Text(
                    'Parabéns!',
                    style: TextStyle(fontSize: 28),
                  )
              ),
            ),
      );
      }
}
class PerguntaApp extends StatefulWidget{ 
      _PerguntaAppState createState(){
        return _PerguntaAppState();
      }
      
}
