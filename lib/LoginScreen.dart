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
            children: <Widget>[
              status == Status.ERROR
              ? Center(
              child: Container(
              padding: EdgeInsets.all(8.0),
              child: Text(error,
                style: TextStyle(color: Colors.red, fontSize: 20.0),),
                ),
              )
              : Container(),
              Container(
                margin: EdgeInsets.only(top: 20.0),
                padding: EdgeInsets.symmetric(horizontal: 20.0),
                child: TextFormField(
                  controller: _usernameController,
                  validator: (value) {
                    if (value.isEmpty) {
                      return 'Please enter Username';
                    }
                    return null;
                  },
                  style: TextStyle(fontSize: 20.0,
                      color: Colors.black,
                      ),
                  decoration: InputDecoration(
                    labelText: 'Username',
                    labelStyle: TextStyle(fontSize: 20.0,
                        color: Colors.black54,
                    ),
                    border: OutlineInputBorder(),
                    contentPadding: EdgeInsets.all(16.0),
                  ),
                ),
              ),
              Container(
                margin: EdgeInsets.only(top: 20.0),
                padding: EdgeInsets.symmetric(horizontal: 20.0),
                child: TextFormField(
                  controller: _passwordController,
                  validator: (value) {
                    if (value.isEmpty) {
                      return 'Please enter password';
                    }
                    return null;
                  },
                  style: TextStyle(fontSize: 20.0,
                      color: Colors.black,),
                  obscureText: _obscureText,
                  decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.all(16.0),
                      labelText: 'Password',
                      labelStyle: TextStyle(fontSize: 20.0,
                          color: Colors.black54,),
                      isDense: true,
                      suffixIcon: IconButton(
                        icon: Icon(Icons.remove_red_eye),
                        color: Colors.black38,
                        onPressed: _toggle,)
                  ),

                ),
              ),
              Container(
                alignment: Alignment.centerRight,
                margin: EdgeInsets.symmetric(vertical: 20.0),
                padding: EdgeInsets.only(right: 20.0),
                child: Text("Forgot Password?",
                  style: TextStyle(
                    fontSize: 16.0,
                    color: Colors.grey[600],
                  ),
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 20.0),
                child: RaisedButton(
                  onPressed: status == Status.PENDING
                      ? null
                      : () async {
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
                  shape: StadiumBorder(),
                  child: Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(vertical: 15.0),
                    decoration: BoxDecoration(
                        gradient: LinearGradient(
                            colors: [Color(0xff457fca), Color(0xff5691c8)],
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                            stops: [0.3,0.7],
                        ),
                        borderRadius: BorderRadius.circular(25.0)),
                    child: status == Status.PENDING
                        ? Row(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: <Widget>[
                            Container(
                              padding: EdgeInsets.only(right: 8.0),
                              child: Text("Login",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 20.0,
                                ),),
                            ),
                            SizedBox(
                              child: CircularProgressIndicator(
                                backgroundColor: Colors.white,
                                strokeWidth: 2.0,
                              ),
                              height: 20.0,
                              width: 20.0,
                            ),
                          ],
                        )
                        : Text("Login",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20.0,
                          ),
                    ),
                  ),
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 100.0),
                margin: EdgeInsets.symmetric(vertical: 20.0),
                child: Row(
                    children: <Widget>[
                        Expanded(
                          child: Container(
                              margin: EdgeInsets.only(right: 20.0),
                              child: Divider(
                                color: Colors.black,
                                height: 30,
                              )),
                        ),
                        Text("OR"),
                        Expanded(
                          child: Container(
                              margin: EdgeInsets.only(left: 20.0),
                              child: Divider(
                                color: Colors.black,
                                height: 30,
                              )),
                        ),
                  ]),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 20.0),
                margin: EdgeInsets.only(bottom: 20.0),
                child: RaisedButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(
                        builder: (context) => RegisterContainer()));
                  },
                  elevation: 8.0,
                  textColor: Colors.white,
                  padding: EdgeInsets.zero,
                  shape: StadiumBorder(),
                  child: Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(vertical: 15.0),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Color(0xff2193b0), Color(0xff6dd5ed)],
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                        stops: [0.3,0.7],
                      ),
                      borderRadius: BorderRadius.circular(25.0),
                    ),
                    child: Text("Register",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20.0,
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