
// ignore_for_file: avoid_print

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:io';
import 'package:get/get.dart';
import '../features/auth/controllers/auth_controller.dart';
import '../util/app_constants.dart';

class HttpApiClient {
  final String appBaseUrl = AppConstants.baseUrl;
  String? token;
  final int timeoutInSeconds = 30;




  Future<dynamic> get(String endpoint) async {
    token = Get.find<AuthController>().getUserToken();

    final response = await http.get(
      Uri.parse('$appBaseUrl$endpoint'),
      headers: { 'Content-Type': 'application/json','Authorization': 'Bearer $token'},
      // headers: { 'Content-Type': 'application/json'},
    );
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load data');
    }
  }



  Future<dynamic> postRequest(String uri, dynamic body) async {
    token = Get.find<AuthController>().getUserToken();
    try {
      if (kDebugMode) {
        debugPrint('====> API Call: $uri\nHeader: $token');
        debugPrint('====> API Body: $body');
      }

      final response = await http
          .post(
        Uri.parse(appBaseUrl + uri),
        body: jsonEncode(body),
        headers: {'Content-Type': 'application/json','Authorization': 'Bearer $token'},
      );

      return jsonDecode(response.body);
    } catch (e) {
      throw Exception('Failed to load data');
    }
  }

  // Future<dynamic> postRequest(String endpoint,body) async {
  //   print(body);
  //   token = Get.find<AuthController>().getUserToken();
  //   var url=Uri.parse(appBaseUrl+endpoint);
  //   final response = await http.post(url,headers: { 'Content-Type': 'application/json','Authorization': 'Bearer $token'},body: jsonEncode(body));
  //   if (response.statusCode == 200) {
  //     return jsonDecode(response.body);
  //   } else {
  //     throw Exception('Failed to load data');
  //   }
  // }


  Future<dynamic> postMultipartData(String uri, imageFile) async {
    try {
      print('rrrrrrrrrrrrrrrrrr $imageFile');
      token = Get.find<AuthController>().getUserToken();
      // print('====> API Body: $body with ${token} picture');

      var request = http.MultipartRequest('POST', Uri.parse(appBaseUrl+uri));
      request.headers.addAll({ 'Content-Type': 'application/json','Authorization': 'Bearer $token'});
      // for(var multipart in multipartBody) {
      //   if(multipart.file != null) {
      //     // Uint8List list = await multipart.file!.readAsBytes();
      //     var length = await multipart.file.length();
      //       var stream = https.ByteStream(multipart.file.openRead());
      //        request.files.add(https.MultipartFile(
      //       multipart.key, stream,length,
      //       filename: '${DateTime.now().toString()}.png',
      //     ));
      //   }
      // }
      if (imageFile != null && imageFile is File ) {
        var stream = http.ByteStream(imageFile.openRead());
        var length = await imageFile.length();
        var multipartFile = http.MultipartFile('reel', stream, length,
            filename: imageFile.path.split('/').last);
        request.files.add(multipartFile);
      }else {
        request.fields['reel'] = imageFile ?? '';
      }
      // request.fields.addAll(body);
      var response = await http.Response.fromStream(await request.send());
      return jsonDecode(response.body);
    } catch (e) {
      print('Exception during API call: $e');
    }
  }

  Future<dynamic> put(String endpoint,body) async {
    token = Get.find<AuthController>().getUserToken();
    final response = await http.put(
      Uri.parse('$appBaseUrl$endpoint'),
      headers: { 'Content-Type': 'application/json','Authorization': 'Bearer $token'},
      body: body,
    );
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load data');
    }
  }


  Future<dynamic> delete(String endpoint) async {
    token = Get.find<AuthController>().getUserToken();
    print(token);
    final response = await http.delete(
      Uri.parse('$appBaseUrl$endpoint'),
      headers: { 'Content-Type': 'application/json','Authorization': 'Bearer $token'},
      // headers: { 'Content-Type': 'application/json'},
    );
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load data');
    }
  }




}