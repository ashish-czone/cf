import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'SpouseAndPartnerScreen.dart';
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
  String dropdownValues = 'Male';
  String dropdownValues2 = 'Male';


  void _eventOneTime(bool newValue) {
    setState(() {
      isChecked = newValue;
    });
  }


  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        title: Text('Your gender and birthday'),
      ),
      body: SingleChildScrollView(
        child: Form(
          key: _formKey4,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Container(
                padding: EdgeInsets.symmetric(horizontal: 30.0, vertical: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    Padding(
                      padding: EdgeInsets.all(0.0),
                      child: Row(
                        children: <Widget>[
                          Expanded(
                            child: DropdownButton<String>(
                              value: dropdownValues,
                              onChanged: (String newValue) {
                                setState(() {
                                  dropdownValues = newValue;
                                });
                              },
                              items: <String>['Male','Female']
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
                padding: EdgeInsets.symmetric(horizontal: 30.0),
                child: Row(
                  children: <Widget>[
                    Container(
                      padding: EdgeInsets.only(right: 20.0),
                      child: Text("DOB:", style: TextStyle(fontSize: 16.0),),
                    ),
                    Expanded(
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
                      ),
                      flex: 6,
                    )

                  ],
                ),

              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 30.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    Row(
                      children: <Widget>[
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 20.0),
                          child: Icon(Icons.wb_incandescent, size: 24.0,),
                        ),
                        Expanded(
                          child: Text(
                            "We need basic info about your spouse/partner so that lorem ipsum lorem ipsum",
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(fontSize: 14.0, height: 1.6),
                            maxLines: 5,
                          ),
                        ),
                      ],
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
                      state.user.gender = dropdownValues;

                      widget.pageController.animateToPage(3, duration: const Duration(milliseconds: 400),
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