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
      body: SafeArea(
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Container(
                  child: Text("Registration Successful!",
                    style: TextStyle(color: Colors.green, fontSize: 30.0),
                  ),
                ),
                Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),
                Container(
                  child: RawMaterialButton(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => MyHomePage()));
                    },
                    child:Container(
                      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 15.0),
                      decoration: BoxDecoration(
                        color: Colors.green,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          Text(
                            "Click To Login",
                            style: TextStyle(color: Colors.white,fontSize: 30.0),
                          ),
                          Padding(padding: EdgeInsets.symmetric(horizontal: 4.0),),
                          Icon(Icons.arrow_forward, color: Colors.white,size: 30.0,)
                        ],
                      )
                    ),
                  ),
                )
              ],

            ),
          ),)
    );
  }
}