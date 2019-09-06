import 'package:flutter/material.dart';
import 'LoginScreen.dart';
import 'main.dart';

class LoginSuccessScreen extends StatefulWidget{
  @override
  _LoginSuccessScreenState createState() => _LoginSuccessScreenState();
}

class _LoginSuccessScreenState extends State<LoginSuccessScreen> {

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text("Login Success"),
      ),
      body: SingleChildScrollView(
        child: Container(
          margin: EdgeInsets.only(left: 100.0, top: 20.0),
          child: Column(

            children: <Widget>[
              Container(
                child: Text("Register Successfull",
                  style: TextStyle(color: Colors.blue,fontSize: 22.0),

                ),
              ),
              Container(
                child: RawMaterialButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => MyHomePage()));
                  },
                  child:Container(

                    decoration: BoxDecoration(
                      color: Colors.blue,


                    ),

                    padding: EdgeInsets.symmetric(horizontal: 3.2,vertical: 4.0),

                    child: Text(
                      "Click To Login",

                      style: TextStyle(color: Colors.white,fontSize: 20.0),
                    ),
                  ),
                ),
              )
            ],

          ),
        ),
      ),
    );
  }
}