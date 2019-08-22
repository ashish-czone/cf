import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:cf/bloc/AuthBloc.dart';
import 'package:cf/Config.dart';

class ApiProvider{

  static Future<http.Response> get(String url){
    try{
      return http.get("http://172.16.0.4:3000/$url", headers: {
        //HttpHeaders.authorizationHeader: "Basic ${authBloc.getToken()}",
        HttpHeaders.contentTypeHeader: "application/json",
        HttpHeaders.acceptHeader: "application/json"
      },
      );
    }
    on Exception catch(e){
      print(e);
    }
  }

  static Future<http.Response> post(String url, dynamic body){
    try{
      return http.post("http://10.0.2.2:3000/${url}", headers: {
        //HttpHeaders.authorizationHeader: "Basic ${authBloc.getToken()}",
        HttpHeaders.contentTypeHeader: "application/json",
        HttpHeaders.acceptHeader: "application/json"
      },
        body: body
      );
    }
    on Exception catch(e){
      print(e);
    }
  }


}