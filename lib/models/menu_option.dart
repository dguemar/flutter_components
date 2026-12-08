import 'package:flutter/material.dart';

class MenuOption {
  final String route;
  final IconData icon; //IconData es el dato del icono que luego le pasaremos dentro de Icon()
  final String name;
  final Widget screen;

  MenuOption({
    required this.route, 
    required this.icon, 
    required this.name, 
    required this.screen
    }); //Al ponerlo entre llaves estamos obligados a escribir route: ..., icon:... al crear el MenuOption()
}