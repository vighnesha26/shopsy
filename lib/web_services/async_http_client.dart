import 'dart:convert';
import 'dart:developer';
import 'dart:typed_data';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../global/functions/auth_handlers_functions.dart';
import './http_client.dart';
import './http_header.dart';
import './http_method.dart';
import './http_query_param.dart';
import './web_service_error.dart';
class AsyncHttpClient {
  HttpClient? _httpClient;
  Function? completion;
  BuildContext? context;

  AsyncHttpClient() {
    _httpClient = HttpClient();
  }
  List<HttpHeader> headers = [];

  getHeaderData() async {



    String token = '';
    // String token = await AllSharedPreferences().getAccessToken();
    headers = [

      // HttpHeader(headerName: "device-type", headerValue: _platform),
      HttpHeader(headerName: "Authorization", headerValue: "Bearer $token" ),

    ];

  }

  Future<void> jsonRequest({
    @required BuildContext? context,
    @required String? url,
    @required HttpMethod? httpMethod,
    String? requestBody,
    // List<HttpQueryParam> queryParams = const [],
    // List<HttpHeader> headers = const [],
    Function? completion,
  }) async {
    this.completion = completion!;
    this.context = context!;
    await getHeaderData();
    // log("headers ${headers![2].headerValue}");
    // log("headers ${headers![3].headerValue}");
    await _httpClient!.jsonRequest(
        url: url!,
        headers: headers,
        httpMethod: httpMethod!,
        requestBody: requestBody ?? "",
        responseFunction: _completionHandler,
        context: context, queryParams: []);
  }
  //
  // Future<void> backgroundJsonRequest({
  //   @required BuildContext? context,
  //   @required String? url,
  //   @required HttpMethod? httpMethod,
  //   String? requestBody,
  //   List<HttpQueryParam> queryParams = const [],
  //   // List<HttpHeader> headers = const [],
  //   Function? completion,
  // }) async {
  //   this.completion = completion!;
  //   this.context = context!;
  //   await getHeaderData();
  //   // log("headers $headers");
  //   await  _httpClient!.jsonRequest(
  //       url: url!,
  //       headers: headers!,
  //       httpMethod: httpMethod!,
  //       requestBody: requestBody!,
  //       responseFunction: _completionHandler,
  //       context: context);
  // }

  Future<void>
  jsonRequestWithQueryParams({
    required BuildContext context,
    required String url,
    required HttpMethod httpMethod,
    String? requestBody,
    required List<HttpQueryParam> queryParams,
    // required List<HttpHeader> headers,
    Function? completion,
  }) async {

    this.completion = completion!;
    this.context = context;
    await getHeaderData();
    await _httpClient!.jsonRequest(
      url: url,
      httpMethod: httpMethod,
      headers: headers,
      requestBody: requestBody ?? "",
      queryParams: queryParams,
      responseFunction: _completionHandler,
      context: context,
    );

    log("finish");
  }

  Future<void> multipartRequest({
    @required String? url,
    @required HttpMethod? httpMethod,
    required Map<String, dynamic> requestBody,
    List<HttpQueryParam> queryParams = const [],
    // List<HttpHeader> headers = const [],
    @required Function? responseFunction,
    @required Uint8List? file,
    required String fileName
  }) async {

    await getHeaderData();
    completion = responseFunction!;

    await _httpClient!.multipartRequest(

      url: url!,
      headers: headers,
      httpMethod: httpMethod!,
      requestBody: requestBody,
      file: file!,
      responseFunction: _completionHandler, fileName: fileName,
    );
  }

  void _completionHandler(response, String socketException) {
  // print("_completionHandler ${response.data}");
  debugPrint('response ${response.toString()}');
  if(socketException == 'file' && response.statusCode==200){
    completion!(response.toString(), "");
    return ;
  }
    else if (socketException.isNotEmpty) {
      completion!("", "Something went wrong");
      return;
    }

    switch (response.statusCode) {
      case 200:
        completion!(response.body, "");
        break;
      case 201:
        completion!(response.body, "");
        break;
      case 432:
        print("434");
        // completion!(response,"");
        print("response ${ response.body}");
        if (response.body != null && response.body.isNotEmpty) {
          // Parse JSON response body
          var responseBody = json.decode(response.body);
          // Extract validation messages
          var validationMessages =
          responseBody['error']['validation_message'] as List<dynamic>;
          // Iterate through each validation message and print it
          for (var message in validationMessages) {
            Dialog(
              child:  Text("wrong")
              //CustomWidgets.customToastMessage("${message['message']}"),
            );
          }


          // Set<String> distinctMessages = {};
          //
          // // Add each message to the set
          // for (var message in validationMessages) {
          //   distinctMessages.add(message['message']);
          //
          // }
          // CustomWidgets.customToastMessage("${distinctMessages}");
        }

        break;
      case 445:
      // ForceUpdateController.getInstance()
      //     .showAlertDialog(context!, response.body);
        break;
      case 400:
        completion!("", WebServiceError.badRequestException.errorString);
        break;
      case 401:

        AuthHandlersFunction().redirectToSwayam();
      case 403:
       // context!.router.pushNamed("/unauthorized");
      // LogoutController.getInstance().logout(context!);
        completion!("", WebServiceError.unAuthorizedException.errorString);
        break;
      case 404:
        completion!("", WebServiceError.notFound.errorString);
        break;
      case 440:
        AuthHandlersFunction().redirectToSwayam();
        completion!("", WebServiceError.notFound.errorString);
        break;
      case 500:
      // LogoutController.getInstance().logout(context);
      // CustomWidgets.customToastMessage("Something went wrong");
      //   completion!("", WebServiceError.serverException.errorString);
        break;
      default:
        completion!("", "Something went wrong");
        break;
    }
  }
}