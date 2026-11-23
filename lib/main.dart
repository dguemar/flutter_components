import 'package:flutter/material.dart';
import 'package:flutter_components/routes/app_routes.dart';
import 'package:flutter_components/theme/app_theme.dart';
import 'screens/screens.dart';



void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Material App',
      //home: Listview2Screen(),
      initialRoute: AppRoutes.initialRoute,
      routes: AppRoutes.getAppRoutes(),
      onGenerateRoute: AppRoutes.onGenerateRoute,
      theme: AppTheme.lightTheme
    );
  }
}

// flutter clean
// flutter pub get 
// flutter build apk --release