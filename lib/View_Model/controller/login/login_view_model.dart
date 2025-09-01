

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:gtex_mvvm/Model/login/user_model.dart';
import 'package:gtex_mvvm/Utiles/utiles.dart';
import 'package:gtex_mvvm/View_Model/controller/user_prefernce/user_preference_view_model.dart';
import 'package:gtex_mvvm/res/route/routes_names.dart';

import '../../../repository/login_repository/login_repository.dart';

class LoginViewModel extends GetxController{


  final _api=LoginRepository();
  final userPref=UserPreference();
  final emailController=TextEditingController().obs;
  final passwordController=TextEditingController().obs;


  final emailFocus=FocusNode().obs;
  final passwordFocus=FocusNode().obs;

  RxBool isLoading=false.obs;


  // void LoginApi(){
  //
  //   Map data={
  //     "email":emailController.value.text,
  //     "password":passwordController.value.text
  //   };
  //
  //   _api.loginApi(data).then((Value){
  //
  //     Utils.toastMessegessuccess("Login success ${Value["token"]}");
  //
  //   }).onError((error,StackTrace){
  //
  //     Utils.toastMesseges(error.toString());
  //
  //   });
  //

  // }


  void LoginApi() async {

    isLoading.value=true;
    try {
      final data = {
        "email": emailController.value.text,
        "password": passwordController.value.text
      };

      final value = await _api.loginApi(data);

      Utils.toastMessegessuccess("Login success ${value["token"]}");

      UserModel model=UserModel(
        token: value["token"],
        isLogin:true
      );

      // userPref.saveUser(UserModel.fromJson(value)).then((onValue){
      //
      //   Get.toNamed(RoutesNames.homeView);
      //
      // }).onError((error,StackTrace){
      //   Utils.toastMesseges(error.toString());
      // });

      userPref.saveUser(model).then((onValue){

        Get.delete<LoginViewModel>();
        Get.toNamed(RoutesNames.homeView);

      }).onError((error,StackTrace){
        Utils.toastMesseges(error.toString());
      });


      isLoading.value=false;

    } catch (error) {
      Utils.toastMesseges(error.toString());
      isLoading.value=false;

    }
  }


}