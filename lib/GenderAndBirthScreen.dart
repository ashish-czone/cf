import 'package:flutter/material.dart';
import 'SpouseAndPartnerScreen.dart';

class GenderAndBirthScreen extends StatefulWidget {

  @override
  _GenderAndBirthScreenState createState() => _GenderAndBirthScreenState();

}

class _GenderAndBirthScreenState extends State<GenderAndBirthScreen> {

  TextEditingController _firstNameController = TextEditingController();
  GlobalKey<FormState> _formKey4 = GlobalKey<FormState>();

  bool isChecked = true;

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
                            child: Text("Your gender and birthday",style: TextStyle(fontSize: 20.0, color: Colors.black, fontWeight: FontWeight.w500),),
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
                      padding: EdgeInsets.only(top:10.0, left: 20.0),
                      child: Row(
                        children: <Widget>[
                          Expanded(
                            child: Text("Field:"),
                            flex: 1,
                          ),
                          Expanded(
                            child: Text("F, 11/12/1970"),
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
                      padding: const EdgeInsets.only(top:10.0, bottom: 30.0),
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
                padding: EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    Padding(
                      padding: EdgeInsets.only(top:10.0, left: 20.0),
                      child: Row(
                        children: <Widget>[
                          Expanded(
                            child: Text("Your spouse/partner",style: TextStyle(fontSize: 20.0, color: Colors.black, fontWeight: FontWeight.w500),),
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
                                      'I have a spouse/partner',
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
                    Navigator.push(context, MaterialPageRoute(builder: (context) => SpouseAndPartnerScreen()));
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