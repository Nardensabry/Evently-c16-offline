import 'package:evently/faiture/auth/Login/Login.dart';
import 'package:evently/faiture/auth/Register/Register.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';


abstract class RoutesManager{
  static const String register="/register";
  static const String login="/login";

  static Route? router (RouteSettings setting){

switch(setting.name) {
  case register:
    {
      return CupertinoPageRoute(builder: (context) => Register());
    }
  case login:
    {}
    return CupertinoPageRoute(builder: (context) => Login());
}}}