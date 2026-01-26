import 'package:flutter/material.dart';
class Respostas extends StatelessWidget{
    final String texto;
    final void Function() onSelecionado;
    Respostas(this.texto,this.onSelecionado);
    Widget build (BuildContext context){
        return  Container(
          width: double.infinity,
          child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 33, 243, 79),
                        foregroundColor: Colors.white
                      ),
                      child: Text(texto),
                      onPressed: onSelecionado,
                    ),
        );
      
    }
}