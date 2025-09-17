import 'package:evently/config/theme/themeData.dart';
import 'package:evently/core/routesManager/routesManager.dart';
import 'package:flutter/material.dart';

void main (){
  runApp( Evently());
}
class Evently extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
  return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute:RoutesManager.register,
      onGenerateRoute:RoutesManager.router ,
      theme:AppTheme.light ,
      themeMode:ThemeMode.light ,
      darkTheme:ThemeData.dark() ,
      locale: Locale('en'),

  );
  }
}
