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
                alignment: Alignment.centerRight,
                margin: EdgeInsets.only(right: 20.0, bottom: 30.0),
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
                  shape: StadiumBorder(),
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 10.0, horizontal: 25.0),
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: BorderRadius.circular(25.0),
                    ),
                    child: Text("Next",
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