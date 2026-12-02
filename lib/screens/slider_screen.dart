import 'package:flutter/material.dart';
import 'package:flutter_components/theme/app_theme.dart';

class SliderScreen extends StatefulWidget {
   
  const SliderScreen({Key? key}) : super(key: key);

  @override
  State<SliderScreen> createState() => _SliderScreenState();
}

class _SliderScreenState extends State<SliderScreen> {

  double _sliderValue=100;
  bool _sliderEnabled=true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Sliders & Checks'),
      ),
      body: Column(
         children: [
          Slider.adaptive( //Adapta los botones según es android o iOS
            activeColor: AppTheme.primary,
            min: 50,
            max: 400,
            value: _sliderValue, 
            onChanged: _sliderEnabled ? (value) { //Si _sliderEnabled es true, permite moverlo y si no se pone en null (bloqueado)
              _sliderValue=value;
              print(value);
              setState(() {
                
              });
            }
            : null
          ),
          Checkbox(
            value: _sliderEnabled, 
            onChanged: (value) {
              _sliderEnabled=value ?? true; //Ponemos que por defecto sea true porque no puede ser nulo un boolean
              setState(() {
                
              });
            },
          ),
          Switch(
            value: _sliderEnabled, 
            onChanged: (value) {
              _sliderEnabled=value ?? true;
              setState(() {
                
              });
            },
          )
        ],
      ),
    );
  }
}