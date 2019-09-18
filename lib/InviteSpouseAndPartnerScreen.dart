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
        title: Text("Invite your Spouse/Partner"),
      ),
      body: SingleChildScrollView(
        child: Form(
          key: _formKey6,
          child: Column(
            children: <Widget>[
              Container(
                margin: EdgeInsets.only(top: 20.0),
                padding: EdgeInsets.symmetric(horizontal: 20.0),
                child: TextFormField(
                  readOnly: true,
                  controller: _urlController,
                  style: TextStyle(fontSize: 20.0, color: Colors.black,),
                  validator: (value){
                    if (value.isEmpty) {
                      return 'Please Enter Url';
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    hintText: 'URL',
                    hintStyle: TextStyle(fontSize: 20.0, color: Colors.black54),
                    suffixIcon: IconButton(
                      icon: Icon(Icons.content_copy),
                      color: Colors.black38,
                      onPressed: (){},
                    ),
                  ),
                ),
              ),
              Container(
                margin: EdgeInsets.symmetric(vertical: 30.0, horizontal: 20.0 ),
                child: Row(
                  children: <Widget>[
                    Container(
                      padding: EdgeInsets.only(right: 20.0),
                      child: Icon(Icons.wb_incandescent, size: 50.0, color: Colors.blueAccent,),
                    ),
                    Expanded(
                      child: Text(
                        "Send this link to your spouse/partner (e.g. via text or email). "
                            "It allows [him] to create [his] profile quickly based on yours (same address, neighborhood,"
                            " children) and connects you both on the app.",
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 18.0),
                        maxLines: 5,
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