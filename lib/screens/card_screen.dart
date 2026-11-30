import 'package:flutter/material.dart';
import 'package:flutter_components/theme/app_theme.dart';

import '../widgets/widgets.dart';

class CardScreen extends StatelessWidget {
   
  const CardScreen({Key? key}) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Tarjetas (cards)'),
      ),
      body: ListView( //Permite tener una seie de Widgets que vamos a definir ahora después
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        children: [
          CustomCardTipo1(),
          SizedBox(height: 10,),
          CustomCardTipo2(nombre: 'San Bernardo', imageUrl: 'https://i.redd.it/s2qbjo13ju1d1.jpg',),
          SizedBox(height: 10,),
          CustomCardTipo2(nombre: 'Perro salchica', imageUrl: 'https://cdn.pixabay.com/photo/2012/08/10/18/52/foxhound-53951_960_720.jpg',),
          SizedBox(height: 10,),
          CustomCardTipo2(nombre: 'Pastor alemán', imageUrl: 'https://thumbs.dreamstime.com/b/e-103091208.jpg',),
          SizedBox(height: 10,),
          CustomCardTipo2(nombre: 'Golden Retriever', imageUrl: 'https://projectupland.com/wp-content/uploads/2025/07/Golden-Retriever-profile.jpg',),
          SizedBox(height: 10,),
          CustomCardTipo2(nombre: 'Bulldog', imageUrl: 'https://cdn.pixabay.com/photo/2026/03/27/17/16/cp17-bulldog-10196217_960_720.jpg',),
        ],
      )
    );
  }
}
