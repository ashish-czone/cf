import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:cf/bloc/AuthBloc.dart';
import 'package:cf/Config.dart';
import 'dart:convert';
import 'package:cf/models/Event.dart';
import 'package:cf/models/Participant.dart';

class DataList<T> {
  final bool success;

  List<T> data;
  T Function(Map<String, dynamic>) fromJson;

  DataList({
    this.success,
    List<dynamic> data,
    this.fromJson
  }) {
    castDataToList(data);
  }

  factory DataList.fromJson(Map<String, dynamic> json, T fromJson(Map<String, dynamic> o)) {
    return DataList(
      success: json['success'],
      data: json['data'],
      fromJson: fromJson,
    );
  }

  void castDataToList(jsonData) {
    this.data = List<T>.from(jsonData.map((x) => fromJson(x)));
  }
}

class ApiProvider{

  static Future<Map> post(String url, Map body) async{
    try{
      var response = await http.post("http://ec2-3-15-210-1.us-east-2.compute.amazonaws.com:3000/${url}", headers: {
        HttpHeaders.authorizationHeader: "Bearer ${authBloc.getToken()}",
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

  static Future<Map<String, dynamic>> get(String url) async{
    try{
      CustomerAccessToken token = await authBloc.getToken();
      Map<String, String> headers = {
        HttpHeaders.authorizationHeader: "Bearer ${token.accessToken}",
        HttpHeaders.contentTypeHeader: "application/json",
        HttpHeaders.acceptHeader: "application/json"
      };
      var response = await http.get("http://ec2-3-15-210-1.us-east-2.compute.amazonaws.com:3000/${url}", headers: headers);
      if(response.statusCode == 200){
        Map<String, dynamic> jsonData = json.decode(response.body);
        return jsonData;

      }else{
        // Do something
      }
    }
    on Exception catch(e){
      print(e);
    }
    return null;
  }
  

}