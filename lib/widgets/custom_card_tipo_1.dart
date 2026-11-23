import 'package:flutter/material.dart';
import 'package:flutter_components/theme/app_theme.dart';

class CustomCardTipo1 extends StatelessWidget {
  const new({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        children: [
          ListTile(
            leading: Icon(Icons.highlight_outlined, color: AppTheme.primary),
            title: Text('Aquí va el título del card'),
            subtitle: Text('Dolore ea ut proident enim nulla ea aliquip dolor aliquip eiusmod ipsum excepteur ut sit. Ipsum officia velit laboris fugiat nisi laborum veniam nulla incididunt laborum. Consectetur amet non voluptate incididunt quis ipsum sint deserunt minim elit eiusmod voluptate id tempor. Nostrud aliqua deserunt sit et et ullamco qui est elit duis. Quis fugiat et exercitation sunt enim sint culpa proident commodo pariatur laborum veniam. Incididunt incididunt ut velit esse culpa consectetur sit.'),
          ),

          Padding(
            padding: const EdgeInsets.only(right: 20.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end, //Para ainear cosas
              children: [
                TextButton(
                  onPressed:() {
                    
                  },
                  child: Text('OK')
                ),
                TextButton(
                  onPressed:() {
                    
                  }, 
                  child: Text('Cancelar')
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}