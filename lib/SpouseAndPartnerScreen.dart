import 'package:flutter/material.dart';
import 'GenderAndBirthScreen.dart';
import 'ChildrenScreen.dart';
import 'package:flutter/services.dart';

class SpouseAndPartnerScreen extends StatefulWidget {

  @override
  _SpouseAndPartnerScreenState createState() => _SpouseAndPartnerScreenState();

}

class _SpouseAndPartnerScreenState extends State<SpouseAndPartnerScreen> {

  TextEditingController _firstNameController = TextEditingController();
  GlobalKey<FormState> _formKey5 = GlobalKey<FormState>();

  bool _obscureText = true;

  void _toggle() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }
  TextEditingController urlController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        title: Text("spouse"),
      ),
      body: SingleChildScrollView(
        child: Form(
          key: _formKey5,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Container(
                padding: EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    Padding(
                      padding: EdgeInsets.only(top:10.0, left: 0.0),
                      child: Row(
                        children: <Widget>[
                          Expanded(
                            child: Text("Invite your spouse/partner",style: TextStyle(fontSize: 20.0, color: Colors.black, fontWeight: FontWeight.w500),),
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
                      padding: EdgeInsets.all(8.0),
                      child: Row(
                        children: <Widget>[
                          Expanded(
                            child: Text("https://:"),
                            flex: 1,
                          ),
                          Expanded(
                            child: TextField(
                                controller: urlController,
                                onChanged: (v) => urlController.text = v,
                                decoration: InputDecoration(
                                )),
                            flex: 4,
                          )

                        ],
                      ),
                    ),
                  ],
                ),
              ),
//              Container(
//                padding: EdgeInsets.only(left: 20.0, right: 20.0),
//                child: Align(
//                  alignment: Alignment.centerRight,
//                  child: Text("Copy",
//                    style: TextStyle(
//                      fontSize: 18.0,
//                      color: Color(0xff9ca0b6),
//                    ),
//                  ),
//                ),
//              ),
              Container(
                padding: EdgeInsets.only(left: 20.0, right: 20.0),
                child: Align(
                  alignment: Alignment.centerRight,
                  child: Text("Copy",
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
                      padding: const EdgeInsets.only(top:20.0),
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
                              "Send this link to your spouse/partner (e.g. via text or email). It allows [him] to create [his] profile quickly based on yours (same address, neighborhood, children) and connects you both on the app.",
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
                    Navigator.push(context, MaterialPageRoute(builder: (context) => ChildrenScreen()));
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