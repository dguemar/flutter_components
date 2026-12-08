import 'package:flutter/material.dart';
import 'package:flutter_components/screens/screens.dart';
import 'package:flutter_components/routes/app_routes.dart';

class HomeScreen extends StatelessWidget {
   
  const HomeScreen({Key? key}) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Componentes de Flutter'),
        //backgroundColor: Colors.blue,
      ),
      body: ListView.separated(
        itemBuilder: (context, index) => ListTile( //Dibuja cada fila
          leading: Icon(AppRoutes.MenuOptions[index].icon),
          //trailing lo coloca al final

          title: Text(AppRoutes.MenuOptions[index].name),
          onTap: () {
            //final route = MaterialPageRoute(builder: (context) => Listview1Screen());
            //Navigator.push(context, MaterialPageRoute(builder: (context) => Listview1Screen());
            Navigator.pushNamed(context, AppRoutes.MenuOptions[index].route);
          },
        ), 
        separatorBuilder: (context, index) => Divider(), 
        itemCount: AppRoutes.MenuOptions.length, //Cuántos elementos hay
        ),
    );
  }
}