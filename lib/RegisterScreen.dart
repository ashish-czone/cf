import 'package:flutter/material.dart';
import 'AddressScreen.dart';


class RegisterScreen extends StatefulWidget {

  @override
  _RegisterScreenState createState() => _RegisterScreenState();

}

class _RegisterScreenState extends State<RegisterScreen> {

  TextEditingController _phoneController = TextEditingController();
  TextEditingController _firstNameController = TextEditingController();
  TextEditingController _lastNameController = TextEditingController();
  TextEditingController _passwordController = TextEditingController();
  GlobalKey<FormState> _formKey2 = GlobalKey<FormState>();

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
      appBar: AppBar(
        title: Text("Register"),
      ),
      body: SingleChildScrollView(
        child: Form(
          key: _formKey2,
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.only(top: 10.0, left: 20.0),
                  child: Text("My Profile Setup", style: TextStyle(fontSize: 20.0, color: Colors.black, fontWeight: FontWeight.w500),),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 30.0, left: 20.0, bottom: 10.0),
                  child: Text("Your name, ID and password", style: TextStyle(fontSize: 20.0, color: Colors.black, fontWeight: FontWeight.w500),),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 20.0),
                  child: TextFormField(
                    controller: _firstNameController,
                    style: TextStyle(fontSize: 20.0, color: Colors.black, fontWeight: FontWeight.w500),
                    validator: (value){
                      if (value.isEmpty) {
                        return 'Please enter some text';
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                      labelText: 'Anna',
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
                        return 'Please enter some text';
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                      labelText: 'Abrams',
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
                        return 'Please enter some text';
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                      labelText: 'Cell Phone',
                      labelStyle: TextStyle(fontSize: 20.0, color: Colors.black54, fontWeight: FontWeight.w700),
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
                    validator: (value){
                      if (value.isEmpty) {
                        return 'Please enter some text';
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
                  margin: EdgeInsets.only(top: 50.0, left: 250.0, right: 20.0),
                  child: RaisedButton(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => AddressScreen()));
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
                        child: Text("Next",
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
      ),
    );
  }

}
