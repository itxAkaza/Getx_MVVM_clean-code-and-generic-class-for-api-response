import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gtex_mvvm/Utiles/utiles.dart';
import 'package:gtex_mvvm/res/Color/app_colors.dart';
import 'package:gtex_mvvm/res/assets/image_assets.dart';
import 'package:gtex_mvvm/res/components/general_exception.dart';
import 'package:gtex_mvvm/res/components/internet_exception.dart';

import '../View_Model/services/splash_services.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {



  SplashServices splashService=SplashServices();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    splashService.isLogin();

  }


  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.tealAccent,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Center(child: Text("Welcome Back",style: TextStyle(color: AppColors.ButtonColor,fontSize: 25),))
        ],
      ),



    );
  }
}
