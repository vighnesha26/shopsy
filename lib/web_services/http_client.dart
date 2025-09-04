import 'dart:async';
import 'dart:developer';
import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;


import '../global/shared_widget/dialog_box.dart';
import './http_header.dart';
import './http_method.dart';
import './http_query_param.dart';


class HttpClient {
  http.Client? client;

  Dio? dio;

  HttpClient() {
    client = http.Client();
    dio = Dio();
  }

  Future<void> jsonRequest({
    required String url,
    required HttpMethod httpMethod,
    required String requestBody,
    required List<HttpQueryParam> queryParams,
    required List<HttpHeader> headers,
    required Function? responseFunction,
    required BuildContext context,
  }) async {

    log("jsonRequest");
    List<HttpHeader> headersToPass = headers;

    if (headersToPass.isEmpty) {
      headersToPass = [];
    }
    headersToPass.add(HttpHeader(
        headerName: 'Content-Type', headerValue: 'application/json'));
    headersToPass
        .add(HttpHeader(headerName: 'Accept', headerValue: 'application/json'));
    debugPrint("jsonRequest url");

    await  _request(
        url: url,
        httpMethod: httpMethod,
        requestBody: requestBody,
        headers: headersToPass,
        queryParams: queryParams,
        responseFunction: responseFunction!,
        context: context);
  }

  Future<void> _request({
    required String url,
    required HttpMethod httpMethod,
    required String requestBody,
    required List<HttpQueryParam> queryParams,
    List<HttpHeader> headers = const [],
    required  responseFunction,
    required BuildContext context,
  }) async {
    try {
      /// REPLACING ANY BLANK OCCURRING SPACES
      var requestUrl = url.replaceAll(' ', '');

      debugPrint("REQUEST URL : $requestUrl  $queryParams");
      Uri? finalUrl;

      if (queryParams.isNotEmpty) {
        // append query params to the url
        finalUrl = Uri(queryParameters: _queryParamsToMap(queryParams));
        finalUrl = Uri.parse(requestUrl + finalUrl.toString());
      }


      Map<String, String> httpHeaders = {};
      if (headers.isNotEmpty) httpHeaders = _headersToMap(headers);

      finalUrl ??= Uri.parse(requestUrl);
      debugPrint("FINAL URL : $finalUrl");

      late http.Response response;


      if(httpMethod ==  HttpMethod.GET ){
        response = await client!
            .get(finalUrl, headers: httpHeaders)
            .timeout(const Duration(seconds: 20));
      }else{
        debugPrint("REQUEST BODY : $requestBody", wrapWidth: 2024);
        await client!
            .post(finalUrl, headers: httpHeaders, body: requestBody).then((value){
          response = value ;
        })
            .timeout(const Duration(seconds: 20));


      }
      // switch (httpMethod) {
      //   case HttpMethod.GET:
      //     response = await client!
      //         .get(finalUrl, headers: httpHeaders)
      //         .timeout(const Duration(seconds: 20));
      //     break;
      //   case HttpMethod.POST:
      //     debugPrint("REQUEST BODY : $requestBody", wrapWidth: 2024);
      //     response = await client!
      //         .post(finalUrl, headers: httpHeaders, body: requestBody)
      //         .timeout(const Duration(seconds: 20));
      //     break;
      // }
      debugPrint('response $response');

      await responseFunction(response, "");

    } on SocketException {

      await responseFunction(null, "SOCKET EXCEPTION");
    } on TimeoutException catch (_) {
      await  responseFunction(null, "SOCKET EXCEPTION");
      // CustomPopups.getInstance().showSlowInternetAlert(context);
    }

  }

  // void multipartRequest({
  //   @required String url,
  //   @required HttpMethod httpMethod,
  //   Map<String, String> requestBody,
  //   @required Function responseFunction,
  //   @required File file,
  // }) async {
  //   var uri = Uri.parse(url);
  //
  //   var request = new http.MultipartRequest('POST', uri);
  //   print("REQUEST : ${request.url}");
  //
  //   print("TYPE : ${file.toString()}");
  //
  //   // var multipartFile = new http.MultipartFile.fromBytes(
  //   //   'attachment',
  //   //   await File.fromUri(Uri.file(file.path)).readAsBytes(),
  //   //   filename: 'testFile.jpg',
  //   //   contentType: MediaType('image', 'jpeg'),
  //   // );
  //   request.files.add(http.MultipartFile(
  //       'attachment', file.readAsBytes().asStream(), file.lengthSync(),
  //       filename: 'test.jpg'));
  //
  //   // add file to multipart
  //   // request.files.add(multipartFile);
  //   request.fields.addAll(requestBody);
  //
  //   List<HttpHeader> headers = [];
  //   headers.add(HttpHeader(
  //       headerName: 'Content-Type', headerValue: 'multipart/form-data'));
  //   headers.add(HttpHeader(headerName: 'Accept', headerValue: '*/*'));
  //
  //   final accessToken = await Auth.getInstance().getAccessToken();
  //   if (accessToken.isNotEmpty) {
  //     headers.add(HttpHeader(
  //         headerName: 'Authorization', headerValue: 'Bearer $accessToken'));
  //   }
  //
  //   Map<String, String> _httpHeaders = {};
  //   if (headers.isNotEmpty) _httpHeaders = _headersToMap(headers);
  //   request.headers.addAll(_httpHeaders);
  //
  //   // // send
  //   print("BEFORE SEND");
  //   var response = await request.send();
  //   print("STATUS CODE : ${response.statusCode}");
  //
  //   print("PHRASE : ${response.reasonPhrase}");
  //
  //   // listen for response
  //   // response.stream.transform(utf8.decoder).listen((value) {
  //   //   print("VALUE : $value");
  //   // });
  //   //
  //   // responseFunction(response);
  // }

  Future<void> multipartRequest({
    required String url,
    required HttpMethod httpMethod,
    required Map<String, dynamic> requestBody,
    required Function responseFunction,
    required Uint8List file,
    required String fileName,
    required List<HttpHeader> headers,
  }) async {
    // var finalRequest = {
    //   requestBody,
    //   "attachment" : await MultipartFile.fromFile('./text.txt', filename: 'upload.txt')
    // };

    Map<String, dynamic> finalRequest = {};
    finalRequest.addAll(requestBody);
    print("FILE NAME : $fileName");



    final file0 = MultipartFile.fromBytes(file, filename: fileName);
    finalRequest.putIfAbsent('file', () => file0);

    var formData = FormData.fromMap(finalRequest);



    try {
       // String accessToken = await shared().getAccessToken();
       String accessToken = '';
      Response response = await dio!.post(
        url,
        data: formData,
        options: Options(
          headers: {
            'Authorization': 'Bearer $accessToken',
            'Accept': '*/*',
            'Content-Type':
            'multipart/form-data; boundary=${formData.boundary}',
          },
          contentType: 'multipart/form-data; boundary=${formData.boundary}',
        ),
      );


      await responseFunction(response, "file");
    } catch (e) {

     const DialogBox();
      print("EXCEPTION1 : ${e.toString()}");

    }

    // TODO : SEND RESPONSE TO CALLBACK
  }

  Map<String, String> _queryParamsToMap(List<HttpQueryParam> httpQueryParams) {
    Map<String, String> queryParams = {};

    for (var param in httpQueryParams) {
      queryParams[param.paramName!] = param.paramValue!;
    }

    return queryParams;
  }

  Map<String, String> _headersToMap(List<HttpHeader> httpHeaders) {
    Map<String, String> headers = {};

    for (var header in httpHeaders) {
      headers[header.headerName!] = header.headerValue!;
    }

    return headers;
  }

  void printWrapped(String text) {
    final pattern = RegExp('.{1,800}'); // 800 is the size of each chunk
    pattern.allMatches(text).forEach((match) => print(match.group(0)));
  }
}