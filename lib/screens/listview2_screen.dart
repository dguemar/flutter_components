import 'package:flutter/material.dart';
//fl-screen pone la plantilla automática
class Listview2Screen extends StatelessWidget {

  final options= const['Vive City', 'San Andreas', 'GTA V', 'GTA VI'];
   
  const Listview2Screen({Key? key}) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Liveview1 Tipo 1"),
      ),
      body: ListView.separated(
        itemBuilder: (context, index) => ListTile(
          trailing: Icon(Icons.arrow_forward_ios_outlined), //Permite añadir un icono a la derecha
          title: Text(options[index]),
          onTap:() {
            final version=options[index];
            print(version);
          },
        ),
        separatorBuilder: (context, index) => Divider(),
        itemCount: options.length
      )
    );
  }
}