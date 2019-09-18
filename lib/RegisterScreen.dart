import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'AddressScreen.dart';
import 'RegisterContainer.dart';
import 'models/User.dart';
import 'bloc/AuthBloc.dart';

enum Status {
  PENDING,
  SUCCESS,
  ERROR
}

class RegisterScreen extends StatefulWidget {

  final PageController pageController;

  RegisterScreen({@required this.pageController});

  @override
  _RegisterScreenState createState() => _RegisterScreenState();

}

class _RegisterScreenState extends State<RegisterScreen> {

  TextEditingController _phoneController = TextEditingController();
  TextEditingController _firstNameController = TextEditingController();
  TextEditingController _userNameController = TextEditingController();
  TextEditingController _lastNameController = TextEditingController();
  TextEditingController _emailController = TextEditingController();
  TextEditingController _passwordController = TextEditingController();
  GlobalKey<FormState> _formKey2 = GlobalKey<FormState>();

  Status status;
  String error;

  bool _obscureText = true;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
//    User user = MyInheritedWidget.of(context).user;
//    _phoneController.text = user.phone;
  }

  void _toggle() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  @override
  Widget build(BuildContext context) {

    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        title: Text("Basic Details"),
      ),
      body: SingleChildScrollView(
        child: Form(
          key: _formKey2,
          child: Column(
              children: <Widget>[
                Container(
                  margin: EdgeInsets.only(top: 20.0),
                  padding: EdgeInsets.symmetric(horizontal: 20.0),
                  child: TextFormField(
                    controller: _userNameController,
                    style: TextStyle(fontSize: 20.0, color: Colors.black),
                    validator: (value){
                      if (value.isEmpty) {
                        return 'Please Enter Username';
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                      labelText: 'Username',
                      labelStyle: TextStyle(fontSize: 20.0, color: Colors.black54),
                    ),
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 20.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      Expanded(
                        child: Container(
                          margin: EdgeInsets.only(right: 10.0),
                          child: TextFormField(
                            controller: _firstNameController,
                            style: TextStyle(fontSize: 20.0, color: Colors.black),
                            validator: (value){
                              if (value.isEmpty) {
                                return 'Please Enter First Name';
                              }
                              return null;
                            },
                            decoration: InputDecoration(
                              labelText: 'First Name',
                              labelStyle: TextStyle(fontSize: 20.0, color: Colors.black54),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Container(
                          margin: EdgeInsets.only(left: 10.0),
                          child: TextFormField(
                            controller: _lastNameController,
                            style: TextStyle(fontSize: 20.0, color: Colors.black),
                            validator: (value){
                              if (value.isEmpty) {
                                return 'Please Enter Last Name';
                              }
                              return null;
                            },
                            decoration: InputDecoration(
                              labelText: 'Last Name',
                              labelStyle: TextStyle(fontSize: 20.0, color: Colors.black54),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 20.0),
                  child: TextFormField(
                    keyboardType: TextInputType.emailAddress,
                    controller: _emailController,
                    style: TextStyle(fontSize: 20.0, color: Colors.black),
                    validator: (value){
                      if (value.isEmpty) {
                        return 'Please Enter Email Address';
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                      labelText: 'Email',
                      labelStyle: TextStyle(fontSize: 20.0, color: Colors.black54),
                    ),
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 20.0),
                  child: TextFormField(
                    keyboardType: TextInputType.phone,
                    controller: _phoneController,
                    style: TextStyle(fontSize: 20.0, color: Colors.black,),
                    validator: (value){
                      if (value.isEmpty) {
                        return 'Please Enter Phone Number';
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                      labelText: 'Phone Number',
                      labelStyle: TextStyle(fontSize: 20.0, color: Colors.black54,),
                    ),
                  ),
                ),
                Container(
                  padding: EdgeInsets.only(left: 20.0, right: 20.0, bottom: 30.0),
                  child: TextFormField(
                    controller: _passwordController,
                    validator: (value){
                      if (value.isEmpty) {
                        return 'Please Enter Password';
                      }
                      return null;
                    },
                    style: TextStyle(fontSize: 20.0, color: Colors.black),
                    obscureText: _obscureText,
                    decoration: InputDecoration(
                        labelText: 'Password',
                        labelStyle: TextStyle(fontSize: 20.0, color: Colors.black54),
                        suffixIcon: IconButton(
                          icon: Icon(Icons.remove_red_eye),
                          color: Colors.black38,
                          onPressed: _toggle,)
                    ),
                  ),
                ),
                Container(
                  alignment: Alignment.centerRight,
                  margin: EdgeInsets.only(bottom: 30.0, right: 20.0),
                  child: RaisedButton(
                    onPressed: () async{
                      if(_formKey2.currentState.validate()){
                        this.setState((){
                          status = Status.PENDING;
                        });

                        final MyInheritedWidgetState state = MyInheritedWidget.of(context);
                        state.user.username = _userNameController.text;
                        state.user.firstname = _firstNameController.text;
                        state.user.lastname = _lastNameController.text;
                        state.user.phone = _phoneController.text;
                        state.user.password = _passwordController.text;
                        state.user.email = _emailController.text;

                        var response = await authBloc.checkUserName(_userNameController.text);
                        if(response["error"] != null){
                          this.setState((){
                            status = Status.ERROR;
                          });
                          Fluttertoast.showToast(msg: response['error']);
                        }else{
                          widget.pageController.animateToPage(1, duration: const Duration(milliseconds: 400),
                              curve: Curves.easeInOut);
                        }
                      }
                    },
                    elevation: 8.0,
                    textColor: Colors.white,
                    padding: EdgeInsets.zero,
                    shape: StadiumBorder(),
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: 10.0, horizontal: 25.0),
                      decoration: BoxDecoration(
                        color: Colors.grey,
                        borderRadius: BorderRadius.circular(25.0),
                      ),
                      child: status == Status.PENDING
                          ? Row(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: <Widget>[
                          Container(
                            padding: EdgeInsets.only(right: 8.0),
                            child: Text("Next",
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
                            : Text("Next",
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
      ),
    );
  }

}
