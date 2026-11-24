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
          CustomCardTipo2(),
        ],
      )
    );
  }
}
