import 'package:flutter/material.dart';
import 'package:flutter_components/screens/repaso//screens.dart';
import 'package:flutter_components/theme/app_theme.dart';

class ReRegistroScreen extends StatefulWidget {

  
   
  const ReRegistroScreen({Key? key}) : super(key: key);

  @override
  State<ReRegistroScreen> createState() => _ReRegistroScreenState();
}

class _ReRegistroScreenState extends State<ReRegistroScreen> {
  bool terminos=false;

  final Map<String,String> formValues={
      'correo':"",
      'contraseña':"",
      'nombre':"",
      'apellido1':"",
      'apellido2':"",
      'edad':"",
      'terminos':"false",
    };
  
  final myFormKey=GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppTheme.primary,
        title: FlutterLogo(),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Form(
          key: myFormKey,
          child: Column(
            children: [
              TextFormField(
                initialValue: formValues['correo'],
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  hintText: 'Correo electrónico'
                ),
                onChanged: (value) {
                  formValues['correo']=value;
                },
                validator: (value) {
                  if(value!.isEmpty){
                    return 'Este campo no puede estar vacío';
                  }
                },
              ),
              Divider(),
              TextFormField(
                obscureText: true,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                decoration: InputDecoration(
                  hintText: 'Contraseña',
                  suffixIcon: IconButton(
                    onPressed: () {
                              
                    }, 
                    icon: Icon(Icons.remove_red_eye_outlined)
                  )
                ),
                onChanged: (value) {
                  formValues['contraseña']=value;
                },
                validator: (value) {
                  if(value!.isEmpty || value.length<6){
                    return 'Debe tener al menos 6 caracteres';
                  }
                },
              ),
              Divider(),
              TextFormField(
                textCapitalization: TextCapitalization.words,
                decoration: InputDecoration(
                  hintText: 'Nombre'
                ),
                onChanged: (value) {
                  formValues['nombre']=value;
                },
                validator: (value) {
                  if(value!.isEmpty || value.length<6){
                    return 'Debe tener al menos 6 caracteres';
                  }
                },
              ),
              Divider(),
              TextFormField(
                textCapitalization: TextCapitalization.words,
                decoration: InputDecoration(
                  hintText: 'Primer apellido'
                ),
                onChanged: (value) {
                  formValues['apellido1']=value;
                },
                validator: (value) {
                  if(value!.isEmpty || value.length<6){
                    return 'Debe tener al menos 6 caracteres';
                  }
                },
              ),
              Divider(),
              TextFormField(
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  hintText: 'Segundo apellido (opcional)'
                ),
                onChanged: (value) {
                  formValues['apellido2']=value;
                },
              ),
              Divider(),
              TextFormField(
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  hintText: 'Tengo más de 18 años'
                ),
                onChanged: (value) {
                  formValues['edad']=value;
                  
                },
                validator: (value) {
                  if(value!.isEmpty){
                    return 'Este campo no puede estar vacío';
                  }
                },
              ),
              Divider(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(child: Text('Et voluptate consequat aute in officia nulla quis tempor dolor nulla elit esse minim. Laboris mollit laborum nostrud pariatur cupidatat pariatur ullamco. Nulla ad minim incididunt enim.',)),
                  Switch(
                    value: terminos, 
                    onChanged: (value) {
                      
                      setState(() {
                        terminos=value;
                        print(terminos);
                      });
                    },
                  )
                ],
              ),
              Divider(),

              ElevatedButton(
                onPressed: () {
                  if(!myFormKey.currentState!.validate()){
                    print("Formulario inválido");
                    return;
                  }
                  if(!terminos){
                    print("Tienes que aceptar los términos y condiciones");
                    return;
                    
                  }

                  print(formValues);
                  //Navigator.push(context, MaterialPageRoute(builder: (context) => ReHomeScreen(),));
                  Navigator.pushNamed(context, 'registro');
                }, 
                child: Text('Regístrate en Iberia Club')
              ),
              
            ],
          )
        ),
      ),
    );
  }
}