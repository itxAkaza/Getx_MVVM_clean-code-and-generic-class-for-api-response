import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gtex_mvvm/View/Splash_Screen.dart';
import 'package:gtex_mvvm/res/getx_localization/locallanguages.dart';
import 'package:gtex_mvvm/res/route/routes.dart';
import 'package:gtex_mvvm/res/route/routes_names.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      initialRoute: RoutesNames.splashScreen,

      locale: Locale("en","US"),// default value
      translations: myLanguagesLocal(),// class which contain values
      fallbackLocale: Locale("en","US"),

      getPages: AppRoutes.appRoutes(),
    );
  }
}

