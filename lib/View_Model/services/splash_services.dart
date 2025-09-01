

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:gtex_mvvm/View_Model/controller/user_prefernce/user_preference_view_model.dart';
import 'package:gtex_mvvm/res/route/routes_names.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashServices{


  UserPreference userPref=UserPreference();





  void isLogin(){

    userPref.getUser().then((Value){

      if(kDebugMode){
        print(Value.token);
      }


      // if(Value.token!.isEmpty || Value.token== "null")
      // {
      //   Timer(const Duration(seconds: 3),
      //           ()=>Get.toNamed(RoutesNames.loginView)
      //   );
      //
      //
      // }

      if(Value.isLogin==false  || Value.isLogin.toString()=="null")
      {
        Timer(const Duration(seconds: 3),
                ()=>Get.toNamed(RoutesNames.loginView)
        );


      }
      else
        {
          Timer(const Duration(seconds: 3),
                  ()=>Get.toNamed(RoutesNames.homeView)
          );

        }


    });





  }

}