
import 'package:get/get.dart';
import 'package:gtex_mvvm/View/Splash_Screen.dart';
import 'package:gtex_mvvm/View/home/home_Screen.dart';
import 'package:gtex_mvvm/View/login/login_view.dart';
import 'package:gtex_mvvm/res/route/routes_names.dart';

class AppRoutes {

  static appRoutes()=>[
    GetPage(
        name: RoutesNames.splashScreen,
        page: ()=>SplashScreen(),
        transition: Transition.leftToRightWithFade,
        transitionDuration: Duration(milliseconds: 250)

    ),

    GetPage(
        name: RoutesNames.loginView,
        page: ()=>LoginView(),
        transition: Transition.leftToRightWithFade,
        transitionDuration: Duration(milliseconds: 250)

    ),

    GetPage(
        name: RoutesNames.homeView,
        page: ()=>HomeScreen(),
        transition: Transition.leftToRightWithFade,
        transitionDuration: Duration(milliseconds: 250)

    ),








  ];


}