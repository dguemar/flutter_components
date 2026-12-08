import 'package:flutter/material.dart';

class AppTheme {
  static const Color primary= Colors.green;

  //Crea una copia del tema claro oficial de Material y modifica solo los componentes que queremos personalizar
  static final ThemeData lightTheme= ThemeData.light().copyWith(
        appBarTheme: AppBarTheme(
          //Color primario
          backgroundColor: primary,
        ),

        //Elementos de lista
        listTileTheme: ListTileThemeData(
          iconColor: primary,
        ),

        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            backgroundColor: Colors.green.withValues(alpha:0.25), //alpha regula la opacidad del color
            foregroundColor: primary,
          )
        ),

        floatingActionButtonTheme: FloatingActionButtonThemeData(
          backgroundColor: primary,
        ),

        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: primary,
            //Shape define la forma del objeto y/o borde
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.zero //Hace un cuadrado, sin esquinas redondeadas
            )
            
          )
        ),
        
        //El themeData se aplica a la clase entera y el theme solo al widget 
        
        inputDecorationTheme: InputDecorationTheme(
          floatingLabelStyle: TextStyle(color: primary),
          enabledBorder: OutlineInputBorder( //Cuando tengo un input sin el foco
            borderSide: BorderSide(color: primary),
            borderRadius: BorderRadius.only(bottomLeft: Radius.circular(20), topRight: Radius.circular(20)),
          ),
          focusedBorder: OutlineInputBorder( //Cuando tengo un input con el foco
            borderSide: BorderSide(color: primary),
            borderRadius: BorderRadius.only(bottomLeft: Radius.circular(20), topRight: Radius.circular(20)),
          ),
          border: OutlineInputBorder( //borde base por defecto
            borderRadius: BorderRadius.only(bottomLeft: Radius.circular(20), topRight: Radius.circular(20)),
          ),
        )
      );
}