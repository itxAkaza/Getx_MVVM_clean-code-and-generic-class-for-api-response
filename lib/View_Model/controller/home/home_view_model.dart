
import 'package:get/get.dart';
import 'package:gtex_mvvm/Model/home/user_list_model.dart';
import 'package:gtex_mvvm/Model/login/user_model.dart';
import 'package:gtex_mvvm/Utiles/utiles.dart';
import 'package:gtex_mvvm/data/responses/status.dart';
import 'package:gtex_mvvm/repository/home_repository/home_reposity.dart';

class HomeController extends GetxController
{


  // status is trigers the rebuild . when it loadin status. ststus show loading
  // when it get change to comple. in ui it becomes complete. switch case. and it uses data

  // we alwayd put our data in varable. in architect. and use methos no assigne
  // new data in the criabel to be used
  final api =HomeReposity();

  final rxRequestStatus=Status.LOADING.obs;// final Rx<Status> rxreq=

  final userList=UserListModel().obs;

  final error="".obs;


  void setRxRequestStatus(Status value)=>rxRequestStatus.value=value;

  void setUserList(UserListModel value)=>userList.value=value;



  void getUserList()async{

    try
    {
      final userList= await api.getUserListApi();
      setRxRequestStatus(Status.Completed);
      setUserList(userList);

    }catch(e)
    {
      setRxRequestStatus(Status.ERROR);
      error.value=e.toString();
      Utils.toastMesseges(e.toString());
    }

  }


  void refreshGetUserList()async{

    setRxRequestStatus(Status.LOADING);
    try
    {
      final userList= await api.getUserListApi();
      setRxRequestStatus(Status.Completed);
      setUserList(userList);

    }catch(e)
    {
      setRxRequestStatus(Status.ERROR);
      error.value=e.toString();
      Utils.toastMesseges(e.toString());
    }

  }




}






//
// class HomeController extends GetxController {
//   final _api = HomeRepository();
//
//   Rx<ApiResponse<UserModel> userList = ApiResponse.loading().obs;
//
//   void fetchUserList() async {
//     userList.value = ApiResponse.loading();
//
//     try {
//       UserModel = await _api.fetchUsers();
//       userList.value = ApiResponse.completed(users);
//     } catch (e) {
//       userList.value = ApiResponse.error(e.toString());
//     }
//   }
// we are creating a new object. this trigers the rebuild and its data is shown
//   @override
//   void onInit() {
//     fetchUserList();
//     super.onInit();
//   }
// }
