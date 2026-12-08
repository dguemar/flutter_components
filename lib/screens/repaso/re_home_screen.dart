import 'package:flutter/material.dart';
import 'package:flutter_components/screens/repaso/screens.dart';
import 'package:flutter_components/theme/app_theme.dart';

class ReHomeScreen extends StatelessWidget {
   
  const ReHomeScreen({Key? key}) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    final myFormKey=GlobalKey<FormState>();

    return Scaffold(
      backgroundColor: AppTheme.primary,

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            children: [
              FlutterLogo(size: 30,),
              Text(
                'Hola, te doy la bienvenida a mi app',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 35,
                  fontWeight: FontWeight.w300,
                  color: Colors.white
                  
                ),
              ),
              SizedBox(height: 20,),
              Text(
                'INICIAR SESIÓN',
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.white
                  
                ),
              ),
              Container(
                padding: EdgeInsets.all(20),
                color: Colors.white,
                child: Form(
                  key: myFormKey,
                  child: Column(
                    children: [
                      TextFormField(
                        validator: (value) {
                          if(value!.isEmpty){
                            return 'Este campo no puede estar vacío';
                          }
                        },
                        decoration: InputDecoration(
                          hintText: 'Email o Número de usuario',
                        ),
                      ),
                      TextFormField(
                        validator: (value) {
                          if(value!.isEmpty){
                            return 'Este campo no puede estar vacío';
                          }
                        },
                        decoration: InputDecoration(
                          hintText: 'Contraseña',
                          suffixIcon: IconButton(
                            onPressed: () {
                              
                            }, 
                            icon: Icon(Icons.remove_red_eye_outlined)
                          ) 
                        )
                      ),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            
                          }, 
                          child: Text('Iniciar sesión'),
                          
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          
                        }, 
                        child: Text('¿Has olvidado tu contraseña?')
                      )
                    ],
                  )
                )
                
              ),
              TextButton.icon(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => ReListviewScreen(),)); 
                },
                label: Text('Continuar como invitado', style: TextStyle(color: Colors.white),),
                icon: Icon(Icons.arrow_forward_ios_outlined, color: Colors.white,),
                iconAlignment: IconAlignment.end,
              ),

              Container(
                padding: EdgeInsets.all(20),
                width: double.infinity,
                color: Colors.white,
                child: Column(
                  children: [
                    Icon(Icons.person),
                    Text(
                      'Quieres disfrutar de las ventajas de registrarte en nuestra app?',
                      textAlign: TextAlign.center,
                    ),
                    TextButton.icon(
                      onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => ReRegistroScreen(),));
                      }, 
                      label: Text('Regístrate'),
                      icon: Icon(Icons.arrow_forward_ios_outlined),
                      iconAlignment: IconAlignment.end,
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}