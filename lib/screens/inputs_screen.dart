import 'package:flutter/material.dart';
import '../widgets/widgets.dart';

class InputsScreen extends StatelessWidget {
   
  const InputsScreen({Key? key}) : super(key: key);
  
  @override
  Widget build(BuildContext context) {

    final myFormKey=GlobalKey<FormState>(); //Guarda el estado interno del widget From y lo necesitamos para validar todos los campos del formuladrio a la vez desde el botón

    final Map<String, String> formValues= {
      'nombre': 'Jason',
      'apellidos': 'Duval',
      'email': 'jason@gta.com',
      'password': 'ilovelucia',
      'role': 'usuario'
    };

    return Scaffold(
      appBar: AppBar(
        title: Text('Formularios: Inputs'),
      ),
      body: SingleChildScrollView( //Permite hacer scroll
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Form(
          key: myFormKey,
          child: Column(
            children: [
              CustomTextFormField(
                hintText: 'Nombre',
                labelText: 'Nombre del usuario',
                helperText: 'Solo letra',
                suffixIcon: Icons.people_outline, 
                icon: Icons.person_2_outlined, 
                formProperty: 'nombre', 
                formValues: formValues,
              ),
              SizedBox(height: 25,),
              CustomTextFormField(
                hintText: 'Apellidos',
                labelText: 'Apellidos de usuario',
                icon: Icons.person_4_sharp, 
                formProperty: 'apellidos', 
                formValues: formValues,
              ),
              SizedBox(height: 25,),
              CustomTextFormField(
                hintText: 'E-Mail',
                labelText: 'E-Mail del usuario',
                icon: Icons.email_outlined,
                keyboardType: TextInputType.emailAddress, //Hace que salga el @ en el teclado 
                formProperty: 'email', 
                formValues: formValues,
              ),
              SizedBox(height: 25,),
              CustomTextFormField(
                hintText: 'Contraseña',
                labelText: 'Contraseña de usuario',
                icon: Icons.lock,
                obscureText: true, 
                formProperty: 'password', 
                formValues: formValues,
              ),
              SizedBox(height: 25,),
              DropdownButtonFormField(
                initialValue: 'usuario',
                items: [
                  DropdownMenuItem(child: Text('Usuario'), value: 'usuario',),
                  DropdownMenuItem(child: Text('Editor'), value: 'editor',),
                  DropdownMenuItem(child: Text('Programador'), value: 'programador',),
                  DropdownMenuItem(child: Text('Admin'), value: 'admin',),
                ],
                onChanged:(value) {
                  print(value);
                  formValues['role']=value ?? 'usuario'; //Aunque no seleccionemos ningun valor, pondreá usuario por defecto
                },
              ),
              SizedBox(height: 50,),
              ElevatedButton(
                onPressed: () {

                  FocusScope.of(context).requestFocus(FocusNode()); //Cuando se pulsa el botón pierde el foco y desparece el teclado

                  if(!myFormKey.currentState!.validate()){
                    print('Formulario no valido');
                    return;
                  }
                  print(formValues);
                }, 
                child: SizedBox(
                  width: double.infinity, //Ocupa todo el ancho
                  child: Center(
                    child: Text("Enviar formulario", ))
                  )
              )
            ],
          ),
        ),
      ),
    );
  }
}

/* Hay 3 estados cuando tiene el foco, cuando no tiene el foco y cuando sale un error
*/