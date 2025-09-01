import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gtex_mvvm/Utiles/utiles.dart';
import 'package:gtex_mvvm/View_Model/controller/home/home_view_model.dart';
import 'package:gtex_mvvm/View_Model/controller/user_prefernce/user_preference_view_model.dart';
import 'package:gtex_mvvm/data/responses/status.dart';
import 'package:gtex_mvvm/res/components/internet_exception.dart';
import 'package:gtex_mvvm/res/route/routes_names.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  UserPreference userPref=UserPreference();

  void Logout(){
    try{
      userPref.removeUser();
      Get.toNamed(RoutesNames.loginView);
    }
    catch(e){
      Utils.toastMesseges(e.toString());
    }

  }

  final myHomeController=Get.put(HomeController());

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    myHomeController.getUserList();
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [

          Obx((){

            switch(myHomeController.rxRequestStatus.value)
            {
              case Status.LOADING:
                return Center(child: CircularProgressIndicator());

              case Status.ERROR:

                // if(myHomeController.error.toString()=="No internet")
                //   {
                //     return InternetException(onTap: myHomeController.refreshGetUserList,);
                //   }

                return Center(child: Text(myHomeController.error.toString()));

              case Status.Completed:

                return Expanded(
                  child: ListView.builder(
                    itemCount: myHomeController.userList.value.data!.length,
                      itemBuilder: (context,index){
                        return Center(
                          child: ListTile(
                            title: Text(myHomeController.userList.value.data![index].firstName.toString()),
                          subtitle: Text(myHomeController.userList.value.data![index].email.toString()),
                          ),
                        );
                      }
                  ),
                );

            }

            return SizedBox();
          }),


          IconButton(onPressed: (){
            myHomeController.refreshGetUserList();

          }, icon: Icon(Icons.restore_from_trash))




        ],
      ),
      floatingActionButton: FloatingActionButton(onPressed: Logout),
    );
  }
}


//
// Obx(() {
// switch (controller.userList.value.status) {
// case Status.LOADING:
// return Center(child: CircularProgressIndicator());
// case Status.ERROR:
// return Center(child: Text("Error: ${controller.userList.value.message}"));
// case Status.Completed:
// final users = controller.userList.value.data!;
// return ListView.builder(
// itemCount: users.length,
// itemBuilder: (context, index) {
// final user = users[index];
// return ListTile(
// leading: CircleAvatar(
// backgroundImage: NetworkImage(user.avatar),
// ),
// title: Text("${user.firstName} ${user.lastName}"),
// subtitle: Text(user.email),
// );
// },
// );
// default:
// return SizedBox();
