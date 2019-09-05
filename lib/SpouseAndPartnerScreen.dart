import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'InviteSpouseAndPartnerScreen.dart';
import 'RegisterContainer.dart';
import 'package:datetime_picker_formfield/datetime_picker_formfield.dart';


class SpouseAndPartnerScreen extends StatefulWidget {

  final PageController pageController;

  SpouseAndPartnerScreen({@required this.pageController});

  @override
  _SpouseAndPartnerScreenState createState() => _SpouseAndPartnerScreenState();

}

class _SpouseAndPartnerScreenState extends State<SpouseAndPartnerScreen> {

  TextEditingController _firstNameController = TextEditingController();
  TextEditingController _lastNameController = TextEditingController();
  TextEditingController _dobController = TextEditingController();

  GlobalKey<FormState> _formKey5 = GlobalKey<FormState>();

  bool isChecked = true;
  String dropdownValues = 'Male';
  String dropdownValues2 = 'Male';

  final format = DateFormat("yyyy-MM-dd HH:mm");
  final initialValue = DateTime.now();

  bool autoValidate = false;
  bool readOnly = true;
  bool showResetIcon = true;
  DateTime value = DateTime.now();
  int changedCount = 0;
  int savedCount = 0;

  void _eventOneTime(bool newValue) {
    setState(() {
      isChecked = newValue;
    });
  }

//  var now = new DateTime.now();
//  var formatter = new DateFormat('yyyy-MM-dd');
//  String formatted = formatter.format(now);

  DateTime selectedDate = DateTime.now();

  Future<Null> _selectDate(BuildContext context) async {
    final DateTime picked = await showDatePicker(
        context: context,
        initialDate: selectedDate,
        firstDate: DateTime(2015, 8),
        lastDate: DateTime(2101));
    if (picked != null && picked != selectedDate)
      setState(() {
        selectedDate = picked;
      });
  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        title: Text('Your Spouse Partner'),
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
                padding: EdgeInsets.symmetric(horizontal: 30.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    Padding(
                      padding: EdgeInsets.all(0.0),
                      child: Row(
                        children: <Widget>[
                          Expanded(
                            child: TextFormField(
                              controller: _firstNameController,
                              style: TextStyle(fontSize: 15.0, color: Colors.black, fontWeight: FontWeight.w500),
                              validator: (value){
                                if (value.isEmpty) {
                                  return 'Please enter some text';
                                }
                                return null;
                              },
                              decoration: InputDecoration(
                                labelText: 'First Name',
                                labelStyle: TextStyle(fontSize: 15.0, color: Colors.black54, fontWeight: FontWeight.w700),

                                //hintText: 'Enter your First Name',
                                //hintStyle: TextStyle(fontSize: 14.0, color: Colors.black54),
                                isDense: true,

                              ),
                            ),
                            flex: 1,
                          ),
                          Expanded(
                            child: TextFormField(
                              controller: _lastNameController,
                              style: TextStyle(fontSize: 15.0, color: Colors.black, fontWeight: FontWeight.w500),
                              validator: (value){
                                if (value.isEmpty) {
                                  return 'Please enter some text';
                                }
                                return null;
                              },
                              decoration: InputDecoration(
                                labelText: 'Last Name',
                                labelStyle: TextStyle(fontSize: 15.0, color: Colors.black54, fontWeight: FontWeight.w700),
                                //hintText: 'Enter your First Name',
                                //hintStyle: TextStyle(fontSize: 14.0, color: Colors.black54),
                                isDense: true,

                              ),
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
                child: Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Row(
                    children: <Widget>[
                      Expanded(
                        child: Text("DOB:"),
                        flex: 4,
                      ),
                      Expanded(
                        child: DateTimeField(
                          format: format,
                          onShowPicker: (context, currentValue) async {
                            final date = await showDatePicker(
                                context: context,
                                firstDate: DateTime(1900),
                                initialDate: currentValue ?? DateTime.now(),
                                lastDate: DateTime(2100));
                            if (date != null) {
                              final time = await showTimePicker(
                                context: context,
                                initialTime:
                                TimeOfDay.fromDateTime(currentValue ?? DateTime.now()),
                              );
                              return DateTimeField.combine(date, time);
                            } else {
//                              this.setState((){
//                                initialValue = currentValue;
//                              });
                              return currentValue;
                            }
                          },
                          autovalidate: autoValidate,
                          validator: (date) => date == null ? 'Invalid date' : null,
//                          initialValue: initialValue,
                          onChanged: (date) => setState(() {
                            value = date;
                            changedCount++;
                          }),
                          onSaved: (date) => setState(() {
                            value = date;
                            savedCount++;
                          }),
                        ),
                        flex: 6,
                      )

                    ],
                  ),
                ),
//                TextFormField(
//                  controller: _dobController,
//                  style: TextStyle(fontSize: 20.0, color: Colors.black, fontWeight: FontWeight.w500),
//                  validator: (value){
//                    if (value.isEmpty) {
//                      return 'Please enter some text';
//                    }
//                    return null;
//                  },
//                  decoration: InputDecoration(
//                    labelText: "DOB",
//                    labelStyle: TextStyle(fontSize: 15.0, color: Colors.black54, fontWeight: FontWeight.w700),
//                    //hintText: 'Enter your First Name',
//                    //hintStyle: TextStyle(fontSize: 14.0, color: Colors.black54),
//                    isDense: true,
//                  ),
//                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    Padding(
                      padding: const EdgeInsets.only(top:0.0),
                      child: Row(
                        children: <Widget>[
                          Expanded(
                            flex: 1,
                            child: Column( // Replace with a Row for horizontal icon + text
                              children: <Widget>[
                                Icon(Icons.wb_incandescent),
                              ],
                            ),
                          ),
                          Expanded(
                            child: Text(
                              "We need basic info about your spouse/partner so that lorem ipsum lorem ipsum",
                              maxLines: 2,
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
                    if(_formKey5.currentState.validate()){
                      final MyInheritedWidgetState state = MyInheritedWidget.of(context);
                      state.user.spouseFirstName = _firstNameController.text;
                      state.user.spouseLastName = _lastNameController.text;
                      state.user.spouseGender = dropdownValues;
                      state.user.spouseDob = value;

                      widget.pageController.animateToPage(4, duration: const Duration(milliseconds: 400),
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