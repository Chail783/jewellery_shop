import 'package:flutter_application_2/views/home.dart';
import 'package:flutter_application_2/views/login.dart';
import 'package:flutter_application_2/views/register.dart';
import 'package:get/get_navigation/get_navigation.dart';

var myRoutes = [
  GetPage(name: "/", page: () => LoginSCreen()),
  GetPage(name: "/register", page: () => RegisterScreen()),
  GetPage(name: "/Home", page: () => HomeScreen()),
];
