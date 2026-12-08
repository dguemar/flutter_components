import 'package:flutter/material.dart';

class CustomCardTipo2 extends StatelessWidget {
  final String imageUrl;
  final String? nombre; //No es obligatorio
  const CustomCardTipo2({super.key, required this.imageUrl, this.nombre});

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias, //Recorta loos bordes por si algún elemento se sale de los bordes de la tarjera
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20)
      ),
      elevation: 10,
      child: Column(
        children: [
          /*Image(
            image: NetworkImage('https://www.viajes4patas.com/images/jblog1/mobile/v4p-612-raza-san-bernardo-1.jpg')
          )*/
          FadeInImage(
            placeholder: AssetImage('assets/jar-loading.gif'), //imagen local que se muestra mientras se descarga la foto de internet
            image: NetworkImage(imageUrl),
            //width: 250, //anchura fija
            width: double.infinity, //ocupa todo el ancho disponible
            height: 350, //altura fija
            fit:  BoxFit.cover, //Recorta imagen automaticamente y la ajusta hasta cubrir todo el espacio
            fadeInDuration: Duration(milliseconds: 1000), //duración de la aparición suave
          ),
          if(nombre!=null)
            Container(
              alignment: AlignmentDirectional.centerEnd,
              padding: EdgeInsets.only(top:10, bottom: 10, right: 10),
              child: Text(nombre ?? 'Perro desconocido')
            )
          
          
        ],
      ),
    );
  }
}