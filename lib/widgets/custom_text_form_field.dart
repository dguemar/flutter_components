import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
  final String? hintText;
  final String? labelText;
  final String? helperText;
  final IconData? suffixIcon;
  final IconData? icon;
  final TextInputType? keyboardType;
  final bool obscureText;
  
  final String formProperty;
  final Map<String, String> formValues;

  const CustomTextFormField({
    Key? key, this.hintText, this.labelText, this.helperText, this.suffixIcon, this.icon, this.keyboardType, this.obscureText=false, required this.formProperty, required this.formValues,
    
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      autofocus: true, //Pone el foco en el primer campo del formulario
      //initialValue: 'Jason Duval', 
      textCapitalization: TextCapitalization.words, //Cada vez que pongo un espacio me pone la primera letra de la siguiente palabra en mayúscula
      keyboardType: keyboardType,
      obscureText: obscureText,
      onChanged: (value) => formValues[formProperty]=value,
      validator:(value) {
        if(value!.length < 3){
          return 'Mínimo 3 caracteres';
        }
      },
      autovalidateMode: AutovalidateMode.onUserInteraction,
      decoration: InputDecoration(
        hintText: hintText, //Texto que aparece de fondo en el input
        labelText: labelText,
        helperText: helperText,
        suffixIcon: Icon(suffixIcon), //Lo pone a la derecha
        icon: Icon(icon),
      ),
    );
  }
}

/**  Widget build(BuildContext context) {
    return TextFormField(
      autofocus: true, //Pone el foco en el primer campo del formulario
      //initialValue: 'Jason Duval',
      textCapitalization: TextCapitalization.words, //Cada vez que pongo un espacio me pone la primera letra de la siguiente palabra en mayúscula
      onChanged: (value) {
        print('value: $value');
      },
      validator:(value) {
        if(value!.length < 3){
          return 'Mínimo 3 caracteres';
        }
      },
      autovalidateMode: AutovalidateMode.onUserInteraction,
      decoration: InputDecoration(
        hintText: 'Introduzca su nombre',
        labelText: 'Nombre',
        helperText: 'Solo letras',
        suffixIcon: Icon(Icons.people_outline), //Lo pone a la derecha
        //prefixIcon: Icon(Icons.person_outline), //Lo pone a la izquierda
        icon: Icon(Icons.person_outline),
        /*border: OutlineInputBorder(
          borderRadius: BorderRadius.only(bottomLeft: Radius.circular(20), topRight: Radius.circular(20))
        )*/
      ),
    );
  }
} */