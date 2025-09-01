
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gtex_mvvm/Utiles/utiles.dart';
import 'package:gtex_mvvm/View_Model/controller/login/login_view_model.dart';
import 'package:gtex_mvvm/View_Model/services/splash_services.dart';
import 'package:gtex_mvvm/res/components/My_button.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {

  final loginVM=Get.put(LoginViewModel());
  final formKey=GlobalKey<FormState>();


  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [

          Form(
            key: formKey,
            child: Column(
              children: [

                TextFormField(
                  controller: loginVM.emailController.value,
                  focusNode: loginVM.emailFocus.value,
                  decoration: InputDecoration(
                      hintText: "Enter Email",
                      border: OutlineInputBorder()
                  ),
                  validator: (value){
                    if(value!.isEmpty){
                      return "Enter Email";
                    }
                    else if(!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)){
                      return "Invalid Email";
                    }
                    return null;

                  },

                  onFieldSubmitted: (value){
                    Utils.fieldFocousChange(context,loginVM.emailFocus.value , loginVM.passwordFocus.value);

                  },
                ),

                SizedBox(height: 13,),
                TextFormField(
                  controller: loginVM.passwordController.value,
                  focusNode: loginVM.passwordFocus.value,
                  decoration: InputDecoration(
                      hintText: "Enter password",
                      border: OutlineInputBorder()
                  ),
                  validator: (value){
                    if(value!.isEmpty){
                      return "Enter Password";
                    }
                    return null;

                  },
                  onFieldSubmitted: (value){

                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: 20,),

          Obx((){
            return MyButton(text: "Login",isloading: loginVM.isLoading.value, ontap: (){
              if(formKey.currentState!.validate())
              {

                loginVM.LoginApi;

              }

            });
          })



        ],
      ),
    );
  }
}
