import 'package:flutter/material.dart';
import 'GenderAndBirthScreen.dart';

class AddressScreen extends StatefulWidget {

  @override
  _AddressScreenState createState() => _AddressScreenState();

}

class _AddressScreenState extends State<AddressScreen> {

  TextEditingController _firstNameController = TextEditingController();
  GlobalKey<FormState> _formKey3 = GlobalKey<FormState>();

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
        title: Text("Your home address"),
      ),
      body: SingleChildScrollView(
        child: Form(
          key: _formKey3,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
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
                    labelText: '761 S Franklin',
                    labelStyle: TextStyle(fontSize: 20.0, color: Colors.black54, fontWeight: FontWeight.w700),
                    //hintText: 'Enter your First Name',
                    //hintStyle: TextStyle(fontSize: 14.0, color: Colors.black54),
                    isDense: true,

                  ),
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Row(
                        children: <Widget>[
                          Expanded(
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
                                labelText: 'City',
                                labelStyle: TextStyle(fontSize: 20.0, color: Colors.black54, fontWeight: FontWeight.w700),
                                //hintText: 'Enter your First Name',
                                //hintStyle: TextStyle(fontSize: 14.0, color: Colors.black54),
                                isDense: true,

                              ),
                            ),
                            flex: 1,
                          ),
                          Expanded(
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
                                labelText: 'State',
                                labelStyle: TextStyle(fontSize: 20.0, color: Colors.black54, fontWeight: FontWeight.w700),
                                //hintText: 'Enter your First Name',
                                //hintStyle: TextStyle(fontSize: 14.0, color: Colors.black54),
                                isDense: true,

                              ),
                            ),
                            flex: 1,
                          ),
                          Expanded(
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
                                labelText: 'Zip',
                                labelStyle: TextStyle(fontSize: 20.0, color: Colors.black54, fontWeight: FontWeight.w700),
                                //hintText: 'Enter your First Name',
                                //hintStyle: TextStyle(fontSize: 14.0, color: Colors.black54),
                                isDense: true,

                              ),
                            ),
                            flex: 1,
                          )
                        ],
                      ),
                    ),
                  ],
                ),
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
                    labelText: 'Neighborhood',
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
                      return 'Please enter some text';
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    labelText: '799 S Franklin',
                    labelStyle: TextStyle(fontSize: 20.0, color: Colors.black54, fontWeight: FontWeight.w700),
                    //hintText: 'Enter your First Name',
                    //hintStyle: TextStyle(fontSize: 14.0, color: Colors.black54),
                    isDense: true,

                  ),
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                      Padding(
                        padding: const EdgeInsets.only(top:50.0),
                        child: Row(
                          children: <Widget>[
                            Expanded(
                              flex: 1,
                              child: FlatButton(
                                onPressed: () => {},
                                child: Column( // Replace with a Row for horizontal icon + text
                                  children: <Widget>[
                                    Icon(Icons.wb_incandescent),
                                  ],
                                ),
                              ),
                            ),
                            Expanded(
                              child: Text(
                                "We need your address, of course, because verything is based on connecting with people near you. However, your exact address will not be seen by others (unless you host an event), but instead we’ll use the approximate address.",                  overflow: TextOverflow.ellipsis,
                                maxLines: 5,
                              ),
                              flex: 4,
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
              Container(
                margin: EdgeInsets.only(top: 50.0, left: 250.0, right: 20.0),
                child: RaisedButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => GenderAndBirthScreen()));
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