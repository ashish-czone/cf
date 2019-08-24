import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:cf/bloc/AuthBloc.dart';
import 'package:cf/Config.dart';
import 'dart:convert';

class ApiProvider{

  static Future<Map> post(String url, Map body) async{
    try{
      var response = await http.post("http://172.16.0.4:3000/${url}", headers: {
        HttpHeaders.authorizationHeader: "Basic ${authBloc.getToken()}",
        HttpHeaders.contentTypeHeader: "application/json",
        HttpHeaders.acceptHeader: "application/json"
      },
        body: jsonEncode(body)
      );
      if(response.statusCode == 200){
        Map<String, dynamic> decoded = jsonDecode(response.body);
        return decoded;
      }else{
        // Do something
      }
    }
    on Exception catch(e){
      print(e);
    }
  }
}