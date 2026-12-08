import 'package:flutter_components/models/models.dart';
import 'package:flutter_components/screens/listview_builder_screen.dart';
import 'package:flutter_components/screens/screens.dart';
import 'package:flutter/material.dart';

class AppRoutes {
  static const initialRoute = 'home';

  static final routes = <String, WidgetBuilder>{
    'registro': (context) => const ReRegistroScreen(),
  };

  static final MenuOptions = <MenuOption>[
    MenuOption(route: 'home', icon: Icons.home_outlined, name: 'Home Screen', screen: HomeScreen()),
    MenuOption(route: 'listview1', icon: Icons.list_alt_outlined, name: 'Listview tipo 1', screen: Listview1Screen()),
    MenuOption(route: 'listview2', icon: Icons.list_sharp, name: 'Listview tipo 2', screen: Listview2Screen()),
    MenuOption(route: 'alert', icon: Icons.add_alert_outlined, name: 'Alerta', screen: AlertScreen()),
    MenuOption(route: 'card', icon: Icons.card_giftcard_outlined, name: 'Tarjetas (cards)', screen: CardScreen()),
    MenuOption(route: 'avatar', icon: Icons.supervised_user_circle_outlined, name: 'Avatar', screen: AvatarScreen()),
    MenuOption(route: 'animated', icon: Icons.animation_outlined, name: 'Animated Container', screen: AnimatedScreen()),
    MenuOption(route: 'inputs', icon: Icons.input_outlined, name: 'Formularios', screen: InputsScreen()),
    MenuOption(route: 'slider', icon: Icons.slideshow, name: 'Sliders y Checks', screen: SliderScreen()),
    MenuOption(route: 'listviewbuilder', icon: Icons.image_rounded, name: 'Scroll infinito', screen: ListViewBuilderScreen()),
    MenuOption(route: 'repaso', icon: Icons.image_rounded, name: 'App de repaso', screen: ReHomeScreen()),
  ];

  static Map<String, Widget Function(BuildContext)> getAppRoutes(){
    Map<String, Widget Function(BuildContext) > AppRoutes = {};

    for ( final option in MenuOptions ){
      AppRoutes.addAll({option.route : ( BuildContext context ) => option.screen});
    }

    return AppRoutes;

  }

      static Route<dynamic> onGenerateRoute ( RouteSettings settings){
        return MaterialPageRoute(
          builder: (context) => AlertScreen()
        );
      }

}
/*class AppRoutes {

  static const initialRoute = '/login';

  static final routes = <String, WidgetBuilder>{
    '/login': (context) => const LoginScreen(),
    '/register': (context) => const RegisterScreen(),
    '/home': (context) => const HomeScreen(),
    '/profile': (context) => const ProfileScreen(),
  };

}
}*/
//Luego Navigator.pushNamed(context, '/home');