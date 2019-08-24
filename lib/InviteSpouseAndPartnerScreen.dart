import 'package:flutter/material.dart';
import 'ChildrenScreen.dart';
import 'RegisterContainer.dart';

class InviteSpouseAndPartnerScreen extends StatefulWidget {

  final PageController pageController;

  InviteSpouseAndPartnerScreen({@required this.pageController});

  @override
  _InviteSpouseAndPartnerScreenState createState() => _InviteSpouseAndPartnerScreenState();

}

class _InviteSpouseAndPartnerScreenState extends State<InviteSpouseAndPartnerScreen> {

  GlobalKey<FormState> _formKey6 = GlobalKey<FormState>();

  TextEditingController _urlController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        title: Text("Invite your spouse/partner"),
      ),
      body: SingleChildScrollView(
        child: Form(
          key: _formKey6,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Container(
                padding: EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 20.0),
                            child: TextFormField(
                              controller: _urlController,
                              style: TextStyle(fontSize: 20.0, color: Colors.black, fontWeight: FontWeight.w500),
                              validator: (value){
                                if (value.isEmpty) {
                                  return 'Please enter some text';
                                }
                                return null;
                              },
                              decoration: InputDecoration(
                                labelText: 'url',
                                labelStyle: TextStyle(fontSize: 20.0, color: Colors.black54, fontWeight: FontWeight.w700),
                                //hintText: 'Enter your First Name',
                                //hintStyle: TextStyle(fontSize: 14.0, color: Colors.black54),
                                isDense: true,

                              ),
                            ),
                          )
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
                              style: TextStyle(fontSize: 14.0, height: 1.6),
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
                    if(_formKey6.currentState.validate()){
                      final MyInheritedWidgetState state = MyInheritedWidget.of(context);
                      state.user.url = _urlController.text;

                      widget.pageController.animateToPage(5, duration: const Duration(milliseconds: 400),
                          curve: Curves.easeInOut);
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