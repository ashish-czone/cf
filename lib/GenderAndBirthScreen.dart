import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'RegisterContainer.dart';
import 'package:datetime_picker_formfield/datetime_picker_formfield.dart';

class BasicDateField extends StatelessWidget {
  final format = DateFormat("yyyy-MM-dd");
  @override
  Widget build(BuildContext context) {
    return Column(children: <Widget>[
      DateTimeField(
        format: format,
        onShowPicker: (context, currentValue) {
          return showDatePicker(
              context: context,
              firstDate: DateTime(1900),
              initialDate: currentValue ?? DateTime.now(),
              lastDate: DateTime(2100));
        },
      ),
    ]);
  }
}


class GenderAndBirthScreen extends StatefulWidget {

  final PageController pageController;

  GenderAndBirthScreen({@required this.pageController});

  @override
  _GenderAndBirthScreenState createState() => _GenderAndBirthScreenState();

}

class _GenderAndBirthScreenState extends State<GenderAndBirthScreen> {

  GlobalKey<FormState> _formKey4 = GlobalKey<FormState>();

  final format = DateFormat("yyyy-MM-dd");
  final initialValue = DateTime.now();

  bool autoValidate = false;
  bool readOnly = true;
  bool showResetIcon = true;
  DateTime value = DateTime.now();
  int changedCount = 0;
  int savedCount = 0;


  bool isChecked = true;
  String genderValue = 'Male';



  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        title: Text('Gender and Birthday'),
      ),
      body: SingleChildScrollView(
        child: Form(
          key: _formKey4,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Container(
                margin: EdgeInsets.only(top: 20.0, left: 20.0, right: 20.0),
                decoration: BoxDecoration(
                  border: Border(bottom: BorderSide(color: Colors.grey, width: 1.0))
                ),
                child: Row(
                  children: <Widget>[
                    Expanded(
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          isExpanded: true,
                          hint: Text("Select Gender"),
                          icon: Icon(Icons.arrow_drop_down, size: 35.0,),
                          value: genderValue,
                          onChanged: (String newValue) {
                            setState(() {
                              genderValue = newValue;
                            });
                          },
                          items: <String>['Male','Female'].map<DropdownMenuItem<String>>((String value) {
                            return DropdownMenuItem<String>(
                                value: value,
                                child: Container(
                                  child: Text(value, style: TextStyle(fontSize: 20.0),),
                                )
                            );
                          })
                              .toList(),
                        ),
                      ),
                    )
                  ],
                )
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 20.0),
                child: DateTimeField(
                  format: format,
                  onShowPicker: (context, currentValue) async {
                    final genderAndBirthDob = await showDatePicker(
                        context: context,
                        firstDate: DateTime(1900),
                        initialDate: currentValue ?? DateTime.now(),
                        lastDate: DateTime(2100));
                    this.setState((){
                      value = genderAndBirthDob;
                    });
                    return genderAndBirthDob;
                  },
                  validator: (date) => date == null ? 'Please Enter DOB' : null,
                  style: TextStyle(fontSize: 20.0, color: Colors.black,),
                  decoration: InputDecoration(
                    labelText: 'Date of Birth',
                    labelStyle: TextStyle(fontSize: 20.0, color: Colors.black54),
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
                        "We need basic info about your spouse/partner so that lorem ipsum lorem ipsum",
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
                    if(_formKey4.currentState.validate()){
                      final MyInheritedWidgetState state = MyInheritedWidget.of(context);
                      state.user.dob = value;
                      state.user.gender = genderValue;

                      widget.pageController.animateToPage(3, duration: const Duration(milliseconds: 400),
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
                        fontSize: 20,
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