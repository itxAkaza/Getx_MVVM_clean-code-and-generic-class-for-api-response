

import 'package:gtex_mvvm/data/network/network_api_services.dart';
import 'package:gtex_mvvm/res/appurl/app_url.dart';

class LoginRepository{

  final _apiServices=NetworkApiServices();

  Future<dynamic> loginApi(var data)async
  {
    
    dynamic response=await _apiServices.postApi(data, AppUrl.loginApi);
    return response;

  }
  
  
  
  
  
  
  
  
  
}