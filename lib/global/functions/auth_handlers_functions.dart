import 'dart:html' as html;


import '../../../web_services/api_constants.dart';


class AuthHandlersFunction {


  Future<void> redirectToSwayam() async {
    // await AllSharedPreferences().saveAccessToken('');
    html.window.top!.location.href =  ApiConstants.devHttpsBaseUrl;

  }
}