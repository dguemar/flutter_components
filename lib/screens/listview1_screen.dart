import 'package:flutter/material.dart';

class Listview1Screen extends StatelessWidget {

  final options= const['Vive City', 'San Andreas', 'GTA V', 'GTA VI'];
   
  const Listview1Screen({Key? key}) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Liveview1 Tipo 1"),
        backgroundColor: Colors.amber,
      ),
      body: ListView(
        children: [
          //Los ... sirven para meter todos los elementos de una lista en otra lista
          ...options.map((e)=> 
            ListTile( //Me permite tener un texto y uno o dos botones (iconos)
              //leading: Icon(Icons.arrow_forward_ios_outlined), //Permite añadir un icono a la izquierda
              trailing: Icon(Icons.arrow_forward_ios_outlined), //Permite añadir un icono a la derecha
              title: Text(e),
              ),
            ).toList()
          

        ],
      )
    );
  }
}