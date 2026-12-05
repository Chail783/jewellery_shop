import 'package:flutter/material.dart';
import 'package:flutter_application_2/configs/routes.dart';

import 'package:get/get_navigation/src/root/get_material_app.dart';

void main() {
  runApp(DaystarApp());
}

class DaystarApp extends StatelessWidget {
  const DaystarApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,

      initialRoute: "/",
      getPages: myRoutes,
    );
  }
}
