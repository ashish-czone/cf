import 'package:flutter/material.dart';
import 'SpouseAndPartnerScreen.dart';

class ChildrenScreen extends StatefulWidget {

  @override
  _ChildrenScreenState createState() => _ChildrenScreenState();

}

class _ChildrenScreenState extends State<ChildrenScreen> {

  TextEditingController _firstNameController = TextEditingController();
  GlobalKey<FormState> _formKey4 = GlobalKey<FormState>();

  bool isChecked = true;
  String dropdownValues = 'M';

  void _eventOneTime(bool newValue) {
    setState(() {
      isChecked = newValue;
    });
  }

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
        title: Text("Children"),
      ),
      body: SingleChildScrollView(
        child: Form(
          key: _formKey4,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Container(
                padding: EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    Padding(
                      padding: EdgeInsets.only(top:10.0, left: 20.0),
                      child: Row(
                        children: <Widget>[
                          Expanded(
                            child: Text("Your Children (living at home)",style: TextStyle(fontSize: 20.0, color: Colors.black, fontWeight: FontWeight.w500),),
                            flex: 1,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    Padding(
                      padding: const EdgeInsets.all(0.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Expanded(child: Column(
                            children: <Widget>[
                              Row(
                                children: <Widget>[
                                  Checkbox(
                                    value: isChecked,
                                    onChanged: _eventOneTime,
                                  ),
                                  GestureDetector(
                                    onTap: () => _eventOneTime(!isChecked),
                                    child: const Text(
                                      'I have children living at home',
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                              flex: 6
                          ),

                        ],
                      ),
                    ),
                  ],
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
                            child: Text("Field:"),
                            flex: 1,
                          ),
                          Expanded(
                            child: Text("Albert, Abrams, 2/22/1970, M"),
                            flex: 4,
                          )

                        ],
                      ),
                    ),
                  ],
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
                              style: TextStyle(fontSize: 15.0, color: Colors.black),
                              validator: (value){
                                if (value.isEmpty) {
                                  return 'Please enter some text';
                                }
                                return null;
                              },
                              decoration: InputDecoration(
                                labelText: 'Alan Abrams',
                                labelStyle: TextStyle(fontSize: 15.0, color: Colors.black54),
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
                              style: TextStyle(fontSize: 15.0, color: Colors.black),
                              validator: (value){
                                if (value.isEmpty) {
                                  return 'Please enter some text';
                                }
                                return null;
                              },
                              decoration: InputDecoration(
                                labelText: '1/1/2010',
                                labelStyle: TextStyle(fontSize: 15.0, color: Colors.black54),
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
                              style: TextStyle(fontSize: 15.0, color: Colors.black),
                              validator: (value){
                                if (value.isEmpty) {
                                  return 'Please enter some text';
                                }
                                return null;
                              },
                              decoration: InputDecoration(
                                labelText: '9yrs',
                                labelStyle: TextStyle(fontSize: 15.0, color: Colors.black54),
                                //hintText: 'Enter your First Name',
                                //hintStyle: TextStyle(fontSize: 14.0, color: Colors.black54),
                                isDense: true,

                              ),
                            ),
                            flex: 1,
                          ),
                          Expanded(
                            child: DropdownButton<String>(
                              value: dropdownValues,
                              onChanged: (String newValue) {
                                setState(() {
                                  dropdownValues = newValue;
                                });
                              },
                              items: <String>['M','F']
                                  .map<DropdownMenuItem<String>>((String value) {
                                return DropdownMenuItem<String>(
                                  value: value,
                                  child: Text(value),
                                );
                              })
                                  .toList(),
                            ),
                            flex: 1,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.only(left: 20.0, right: 20.0),
                child: Align(
                  alignment: Alignment.centerRight,
                  child: Text("Add New +",
                    style: TextStyle(
                      fontSize: 18.0,
                      color: Color(0xff9ca0b6),
                    ),
                  ),
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    Padding(
                      padding: const EdgeInsets.only(top:10.0),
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
                              "We need basic info about your spouse/partner so that lorem ipsum lorem ipsum",
                              maxLines: 2,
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
                      child: Text("Finish",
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