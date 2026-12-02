import 'dart:math';

import 'package:flutter/material.dart';

class AnimatedScreen extends StatefulWidget {
   
  const AnimatedScreen({Key? key}) : super(key: key);

  @override
  State<AnimatedScreen> createState() => _AnimatedScreenState();
}

class _AnimatedScreenState extends State<AnimatedScreen> {

  double _width=50; // _ es para declarar propiedades privadas
  double _height=50;
  Color _color=Colors.blue;
  BorderRadiusGeometry _borderRadius=BorderRadiusGeometry.circular(10);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Animated Container'),
      ),
      body: Center(
         child: Container(
          width: _width,
          height: _height,
          decoration: BoxDecoration(
            color: _color, //aunque el color puede ir solo, si le aplicas el border radius dentro de un decoration peta si no lo metes dentro del decoration
            borderRadius: _borderRadius,
          ),
         ),
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.play_arrow_outlined, size: 50,),
        onPressed: () {
          _width=Random().nextDouble() * 300;
          _height=Random().nextDouble() * 300;
          _color=Color.fromARGB(Random().nextInt(255), Random().nextInt(255), Random().nextInt(255), Random().nextInt(255));
          _borderRadius=BorderRadiusGeometry.circular(Random().nextDouble()*100);
          setState(() {
            
          });
        },
      ),
    );
  }
}