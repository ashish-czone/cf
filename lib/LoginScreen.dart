import 'package:flutter/material.dart';
import 'bloc/AuthBloc.dart';
import 'RegisterContainer.dart';
import 'MessagesScreen.dart';
import 'TabControllerWidget.dart';
import 'package:cf/models/Event.dart';

enum Status {
  PENDING,
  SUCCESS,
  ERROR
}

class LoginScreen extends StatefulWidget{

  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  Status status;

  String error;

  GlobalKey<FormState> _formKey1 = GlobalKey<FormState>();
  TextEditingController _usernameController = TextEditingController();
  TextEditingController _passwordController = TextEditingController();

  bool _obscureText = true;

  void _toggle() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
        body: SingleChildScrollView(
          child: Form(
          key: _formKey1,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Center(
                child: Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text(status == Status.ERROR ? error : '',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.red, fontSize: 16.0),),
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 20.0),
                child: TextFormField(
                  controller: _usernameController,
                  style: TextStyle(fontSize: 20.0,
                      color: Colors.black,
                      fontWeight: FontWeight.w500),
                  validator: (value) {
                    if (value.isEmpty) {
                      return 'Please enter Username';
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    labelText: 'Username',
                    labelStyle: TextStyle(fontSize: 20.0,
                        color: Colors.black54,
                        fontWeight: FontWeight.w700),
                    //hintText: 'Enter your First Name',
                    //hintStyle: TextStyle(fontSize: 14.0, color: Colors.black54),
                    isDense: true,

                  ),
                ),
              ),
              Container(
                padding: EdgeInsets.only(top: 20.0, left: 20.0, right: 20.0),
                child: TextFormField(
                  controller: _passwordController,
                  validator: (value) {
                    if (value.isEmpty) {
                      return 'Please enter password';
                    }
                    return null;
                  },
                  style: TextStyle(fontSize: 20.0,
                      color: Colors.black,
                      fontWeight: FontWeight.w500),
                  obscureText: _obscureText,
                  decoration: InputDecoration(
                      labelText: 'Password',
                      labelStyle: TextStyle(fontSize: 20.0,
                          color: Colors.black54,
                          fontWeight: FontWeight.w700),
                      isDense: true,
                      suffixIcon: IconButton(
                        icon: Icon(Icons.remove_red_eye),
                        color: Colors.black38,
                        onPressed: _toggle,)
                  ),
                ),
              ),
              Container(
                padding: EdgeInsets.only(top: 40.0, left: 20.0, right: 20.0),
                child: Align(
                  alignment: Alignment.centerRight,
                  child: Text("Forgot Password?",
                    style: TextStyle(
                      fontSize: 18.0,
                      color: Color(0xff9ca0b6),
                    ),
                  ),
                ),
              ),
              Container(
                margin: EdgeInsets.only(top: 50.0, left: 20.0, right: 20.0),
                child: RaisedButton(
                  onPressed: status == Status.PENDING? null: () async {
                    if (_formKey1.currentState.validate()) {
                      this.setState((){
                        status = Status.PENDING;
                      });
                      var response = await authBloc.login(_usernameController.text, _passwordController.text);
                      if(response["error"] != null){
                        this.setState((){
                          status = Status.ERROR;
                          error = response['error'];
                        });
                      }else{
                        Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(builder: (context) => TabControllerWidget()),
                            (Route route) => false
                        );
                      }

                    }
                  },
                  elevation: 8.0,
                  textColor: Colors.white,
                  padding: EdgeInsets.zero,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25.0)),
                  child: Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(vertical: 10.0),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                        // Add one stop for each color. Stops should increase from 0 to 1
                        stops: [0.1, 0.7],
                        colors: [
                          // Colors are easy thanks to Flutter's Colors class.
                          Colors.black12,
                          Colors.black12,
                        ],
                      ),
                      borderRadius: BorderRadius.circular(25.0),
                    ),
                    child: Center(
                      child: status == Status.PENDING?
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          Padding(
                            padding: const EdgeInsets.only(right: 8.0),
                            child: Text("Login",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                              ),),
                          ),
                          SizedBox(
                            child: CircularProgressIndicator(
  //                            backgroundColor: Colors.white,
                            ),
                            height: 20.0,
                            width: 20.0,
                          ),
                        ],
                      ): Text("Login",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                        ),),
                    ),
                  ),
                ),
              ),
              Container(
                margin: EdgeInsets.symmetric(vertical: 20.0),
                child: Row(children: <Widget>[
                  Expanded(
                    child: Container(
                        margin: EdgeInsets.only(left: 100.0, right: 20.0),
                        child: Divider(
                          color: Colors.black,
                          height: 30,
                        )),
                  ),
                  Text("OR"),
                  Expanded(
                    child: Container(
                        margin: EdgeInsets.only(left: 20.0, right: 100.0),
                        child: Divider(
                          color: Colors.black,
                          height: 30,
                        )),
                  ),
                ]),
              ),
              Container(
                margin: EdgeInsets.only(top: 50.0, left: 20.0, right: 20.0, bottom: 50.0),
                child: RaisedButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(
                        builder: (context) => RegisterContainer()));
                  },
                  elevation: 8.0,
                  textColor: Colors.white,
                  padding: EdgeInsets.zero,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25.0)),
                  child: Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(vertical: 10.0),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                        // Add one stop for each color. Stops should increase from 0 to 1
                        stops: [0.1, 0.7],
                        colors: [
                          // Colors are easy thanks to Flutter's Colors class.
                          Colors.grey,
                          Colors.grey,
                        ],
                      ),
                      borderRadius: BorderRadius.circular(25.0),
                    ),
                    child: Center(
                      child: Text("Register",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                        ),
                      ),
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      )
    );
  }
}