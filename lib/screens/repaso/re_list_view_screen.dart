import 'package:flutter/material.dart';
import 'package:flutter_components/screens/repaso/re_home_screen.dart';
import 'package:flutter_components/screens/repaso/re_tarjetas_screen.dart';

class ReListviewScreen extends StatelessWidget {
   
  const ReListviewScreen({Key? key}) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        
        automaticallyImplyLeading: false,
        title: Text('Bienvenido/a'),
        actions: [
          CircleAvatar(

            child: Icon(Icons.person_2_outlined),
          )
        ],
      ),
      body: ListView(
        children: [
          ListTile(
            leading: Icon(Icons.add_alert, fontWeight: FontWeight.bold,),
            title: Text("Alerta"),
            trailing: Icon(Icons.arrow_forward),
            onTap: () {
              showDialog(
                context: context, 
                builder: (context) {
                  return AlertDialog(
                    title: Text('Aviso'),
                    content: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text('El sistema de reservas está deshabilitado en estos momentos'),
                        SizedBox(height: 20,),
                        FlutterLogo(size: 50,),
                      ],
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context), 
                        child: Text('Aceptar')
                      )
                    ],
                  );
                },
              );
            },
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.card_giftcard, fontWeight: FontWeight.bold,),
            title: Text("Tarjetas"),
            trailing: Icon(Icons.arrow_forward),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => ReTarjetasScreen(),)),

          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.screen_lock_landscape, fontWeight: FontWeight.bold,),
            title: Text("Otro screen"),
            trailing: Icon(Icons.arrow_forward),            
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => ReHomeScreen(),)),

          ),
          Divider(),
          
        ],
      ),
    );
  }

}