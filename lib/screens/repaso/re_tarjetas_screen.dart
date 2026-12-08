import 'package:flutter/material.dart';

class ReTarjetasScreen extends StatelessWidget {
   
  const ReTarjetasScreen({Key? key}) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 216, 215, 215),
      appBar: AppBar(
        title: FlutterLogo(),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          spacing: 20,
          children: [
            Row(
              spacing: 20,
              children: [
                CustomTarjeta(icono: Icons.message, titulo: 'Mi Tarjeta', subtitulo: 'Me encantan mis tarjetas, prefectas para repasar',),
                CustomTarjeta(icono: Icons.message, titulo: 'Mi Tarjeta', subtitulo: 'Me encantan mis tarjetas, prefectas para repasar',),
              ],
            ),
            Row(
              spacing: 20,
              children: [
                CustomTarjeta(icono: Icons.message, titulo: 'Mi Tarjeta', subtitulo: 'Me encantan mis tarjetas, prefectas para repasar',),
                CustomTarjeta(icono: Icons.message, titulo: 'Mi Tarjeta', subtitulo: 'Me encantan mis tarjetas, prefectas para repasar',),
              ],
            ),
            Row(
              spacing: 20,
              children: [
                CustomTarjeta(icono: Icons.message, titulo: 'Mi Tarjeta', subtitulo: 'Me encantan mis tarjetas, prefectas para repasar',),
                CustomTarjeta(icono: Icons.message, titulo: 'Mi Tarjeta', subtitulo: 'Me encantan mis tarjetas, prefectas para repasar',),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class CustomTarjeta extends StatelessWidget {
  final IconData icono;
  final String titulo;
  final String subtitulo;
  
  const CustomTarjeta({
    super.key, required this.icono, required this.titulo, required this.subtitulo,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        height: 150,
        color: Colors.white,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icono),
              Text(titulo, textAlign: TextAlign.center, style: TextStyle(fontSize: 20),),
              Text(subtitulo, textAlign: TextAlign.center,)
            ],
          ),
        ),
      ),
    );
  }
}