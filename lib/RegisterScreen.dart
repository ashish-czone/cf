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
        title: Text("My Profile Setup"),
      ),
      body: SingleChildScrollView(
        child: Form(
          key: _formKey2,
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Padding(
                  padding: EdgeInsets.only(top: 30.0, left: 20.0, bottom: 10.0),
                  child: Text("Your name, ID and password", style: TextStyle(fontSize: 20.0, color: Colors.black, fontWeight: FontWeight.w500),),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 20.0),
                  child: TextFormField(
                    controller: _userNameController,
                    style: TextStyle(fontSize: 20.0, color: Colors.black, fontWeight: FontWeight.w500),
                    validator: (value){
                      if (value.isEmpty) {
                        return 'Please Enter User Name';
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                      labelText: 'User Name',
                      labelStyle: TextStyle(fontSize: 20.0, color: Colors.black54, fontWeight: FontWeight.w700),
                      //hintText: 'Enter your First Name',
                      //hintStyle: TextStyle(fontSize: 14.0, color: Colors.black54),
                      isDense: true,
                    ),
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 20.0),
                  child: TextFormField(
                    controller: _firstNameController,
                    style: TextStyle(fontSize: 20.0, color: Colors.black, fontWeight: FontWeight.w500),
                    validator: (value){
                      if (value.isEmpty) {
                        return 'Please Enter First Name';
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                      labelText: 'First Name',
                      labelStyle: TextStyle(fontSize: 20.0, color: Colors.black54, fontWeight: FontWeight.w700),
                      //hintText: 'Enter your First Name',
                      //hintStyle: TextStyle(fontSize: 14.0, color: Colors.black54),
                      isDense: true,

                    ),
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 20.0),
                  child: TextFormField(
                    controller: _lastNameController,
                    style: TextStyle(fontSize: 20.0, color: Colors.black, fontWeight: FontWeight.w500),
                    validator: (value){
                      if (value.isEmpty) {
                        return 'Please Enter Last Name';
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                      labelText: 'Last Name',
                      labelStyle: TextStyle(fontSize: 20.0, color: Colors.black54, fontWeight: FontWeight.w700),
                      //hintText: 'Enter your First Name',
                      //hintStyle: TextStyle(fontSize: 14.0, color: Colors.black54),
                      isDense: true,

                    ),
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 20.0),
                  child: TextFormField(
                    controller: _emailController,
                    style: TextStyle(fontSize: 20.0, color: Colors.black, fontWeight: FontWeight.w500),
                    validator: (value){
                      if (value.isEmpty) {
                        return 'Please Enter Email Address';
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                      labelText: 'Email',
                      labelStyle: TextStyle(fontSize: 20.0, color: Colors.black54, fontWeight: FontWeight.w700),
                      //hintText: 'Enter your First Name',
                      //hintStyle: TextStyle(fontSize: 14.0, color: Colors.black54),
                      isDense: true,

                    ),
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 20.0),
                  child: TextFormField(
                    controller: _phoneController,
                    style: TextStyle(fontSize: 20.0, color: Colors.black, fontWeight: FontWeight.w500),
                    validator: (value){
                      if (value.isEmpty) {
                        return 'Please Enter Phone Number';
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                      labelText: 'Phone Number',
                      labelStyle: TextStyle(fontSize: 20.0, color: Colors.black54, fontWeight: FontWeight.w700),
                      //hintText: 'Enter your First Name',
                      //hintStyle: TextStyle(fontSize: 14.0, color: Colors.black54),
                      isDense: true,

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
                    style: TextStyle(fontSize: 20.0, color: Colors.black, fontWeight: FontWeight.w500),
                    obscureText: _obscureText,
                    decoration: InputDecoration(
                        labelText: 'Password',
                        labelStyle: TextStyle(fontSize: 20.0, color: Colors.black54, fontWeight: FontWeight.w700),
                        isDense: true,
                        suffixIcon: IconButton(
                          icon: Icon(Icons.remove_red_eye), color: Colors.black38, onPressed: _toggle,)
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
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25.0)),
                    child: Container(
                      width: 100.0,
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
                        child: status == Status.PENDING?
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            Padding(
                              padding: const EdgeInsets.only(right: 8.0),
                              child: Text("Next",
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
                        ): Text("Next",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                          ),),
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
