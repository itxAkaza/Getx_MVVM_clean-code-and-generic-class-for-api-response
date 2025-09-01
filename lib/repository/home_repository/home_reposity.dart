

import 'package:gtex_mvvm/Model/home/user_list_model.dart';
import 'package:gtex_mvvm/Model/login/user_model.dart';
import 'package:gtex_mvvm/data/network/network_api_services.dart';
import 'package:gtex_mvvm/res/appurl/app_url.dart';

class HomeReposity{

  final _apiServices=NetworkApiServices();

  Future<UserListModel> getUserListApi()async
  {

    dynamic response=await _apiServices.getApi(AppUrl.userListApi);
    return UserListModel.fromJson(response);



  }









}