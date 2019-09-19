import 'package:flutter/material.dart';
import 'models/Event.dart';
import 'dart:convert';
import 'package:cf/bloc/EventBloc.dart';
import 'package:intl/intl.dart';
import 'package:datetime_picker_formfield/datetime_picker_formfield.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';
import 'resources/UserProvider.dart';
import 'models/User.dart';

enum Status{
  PENDING,
  SUCCESS,
  ERROR
}

class BasicDateField extends StatelessWidget {
  final format = DateFormat("yyyy-MM-dd");
  @override
  Widget build(BuildContext context) {
    return Column(children: <Widget>[
      Text('Basic date field (${format.pattern})'),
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

class BasicTimeField extends StatelessWidget {
  final format = DateFormat("HH:mm");
  @override
  Widget build(BuildContext context) {
    return Column(children: <Widget>[
      Text('Basic time field (${format.pattern})'),
      DateTimeField(
        format: format,
        onShowPicker: (context, currentValue) async {
          final time = await showTimePicker(
            context: context,
            initialTime: TimeOfDay.fromDateTime(currentValue ?? DateTime.now()),
          );
          return DateTimeField.convert(time);
        },
      ),
    ]);
  }
}

class NewEventScreen extends StatefulWidget {
  NewEventScreen({Key key}) : super(key: key);

  @override
  _NewEventScreenState createState() => _NewEventScreenState();
}

class _NewEventScreenState extends State<NewEventScreen> {
  final _formKey = GlobalKey<FormState>();

  final format = DateFormat("yyyy-MM-dd HH:mm");
  final initialValue = DateTime.now();

  bool autoValidate = false;
  bool readOnly = true;
  bool showResetIcon = true;
  DateTime value = DateTime.now();
  int changedCount = 0;
  int savedCount = 0;

  Status status;

  List<User> users = List();

  @override
  void initState() {
    setState(() {
      _radioValue = "isPublic";
    });
    rangeValues = RangeValues(minValue, maxValue);
    super.initState();
  }

  List<PublicInviteCondition> conditions = List();

  Event event = Event();

  bool pending = false;
  bool success = true;
  bool isChecked = true;
  bool isPublic = true;
  bool isPrivate = true;
  bool isToggle = true;

  void _eventOneTime(bool newValue) {
    setState(() {
        isChecked = newValue;
    });
  }

  void _eventPrivate(bool newValue) {
    setState(() {
      isPrivate = newValue;
    });
  }

  void _eventPublic(bool newValue) {
    setState(() {
      isPublic = newValue;
    });
  }

  void addChild(String rangeValue, String userTypeValue, String age1, String age2){
    this.setState((){
      conditions.add(PublicInviteCondition(
        range: enumFromString(Range.values, rangeValue),
        userType: enumFromString(UserType.values, userTypeValue),
        ages: [age1, age2]
      ));
    });
    Navigator.of(context).pop();
  }

  void removeChild(PublicInviteCondition publicInviteCondition){
    this.setState((){
      conditions.remove(publicInviteCondition);
    });
  }

  String _radioValue; //Initial definition of radio button value
  String choice;

  void radioButtonChanges(String value) {
    setState(() {
      _radioValue = value;
      switch (value) {
        case 'isPublic':
          choice = value;
          break;
        case 'isPrivate':
          choice = value;
          break;
        default:
          choice = null;
      }
    });
  }

  String userType="Everyone";
  String range="Age Range";

  double minValue = 10.0;
  double maxValue = 75.0;
  RangeValues rangeValues;

  TextEditingController _nameController = TextEditingController();
  TextEditingController _organizerController = TextEditingController();
  TextEditingController _hostController = TextEditingController();
  TextEditingController _locationController = TextEditingController();
  TextEditingController _recurringEveryController = TextEditingController();
  TextEditingController _age1Controller = TextEditingController();
  TextEditingController _age2Controller = TextEditingController();
  GlobalKey<FormState> _formKey2 = GlobalKey<FormState>();

  Future<String> _asyncPublicInvite(BuildContext context) async {
        return showDialog<String>(
        context: context,
            builder: (BuildContext context) {
              return StatefulBuilder(builder: (context, setDialogState){
                return AlertDialog(
                  title: Text('Filter the people you want to invite',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.black54),),
                  content: Form(
                    key: _formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        Container(
                            margin: EdgeInsets.symmetric(horizontal: 10.0, vertical: 5.0),
                            decoration: BoxDecoration(
                                border: Border(bottom: BorderSide(color: Colors.grey, width: 1.0))
                            ),
                            child: Row(
                              children: <Widget>[
                                Expanded(
                                  child: DropdownButtonHideUnderline(
                                    child: DropdownButton<String>(
                                      isExpanded: true,
                                      hint: Text("Type of person",
                                        style: TextStyle(
                                          fontSize: 16.0,
                                          color: Colors.black54,
                                        ),
                                      ),
                                      icon: Icon(Icons.arrow_drop_down,),
                                      value: userType,
                                      onChanged: (String newValue) {
                                        setDialogState(() {
                                          userType = newValue;
                                        });
                                      },
                                      items: <String>['Everyone','Adults', 'Kids', 'Men','Women', 'Moms','Dads', 'Couples', 'Singles']
                                          .map<DropdownMenuItem<String>>((String value) {
                                        return DropdownMenuItem<String>(
                                          value: value,
                                          child: Text(value, style: TextStyle(fontSize: 16.0),),
                                        );
                                      }).toList(),
                                    ),
                                  ),
                                )
                              ],
                            )
                        ),
                        Container(
                            margin: EdgeInsets.symmetric(horizontal: 10.0, vertical: 5.0),
                            decoration: BoxDecoration(
                                border: Border(bottom: BorderSide(color: Colors.grey, width: 1.0))
                            ),
                            child: Row(
                              children: <Widget>[
                                Expanded(
                                  child: DropdownButtonHideUnderline(
                                    child: DropdownButton<String>(
                                      isExpanded: true,
                                      hint: Text("Age Group",
                                        style: TextStyle(
                                          fontSize: 16.0,
                                          color: Colors.black54,
                                        ),
                                      ),
                                      icon: Icon(Icons.arrow_drop_down,),
                                      value: range,
                                      onChanged: (String newValue) {
                                        setDialogState(() {
                                          range = newValue;
                                        });
                                      },
                                      items: <String>['Age Range','Between','Over', 'Under']
                                          .map<DropdownMenuItem<String>>((String value) {
                                        return DropdownMenuItem<String>(
                                          value: value,
                                          child: Text(value, style: TextStyle(fontSize: 16.0),),
                                        );
                                      }).toList(),
                                    ),
                                  ),
                                )
                              ],
                            )
                        ),
                        range == 'Between'
                            ? Container(
                              margin: EdgeInsets.only(top: 30.0, left: 10.0, right: 10.0),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: <Widget>[
                                  Text(rangeValues.start.toInt().toString(), style: TextStyle(fontSize: 14.0, color: Colors.blueGrey),),
                                  Expanded(
                                    child: RangeSlider(
                                      min: minValue,
                                      max: maxValue,
                                      divisions: 65,
                                      labels: RangeLabels(
                                          rangeValues.start.toInt().toString(),
                                          rangeValues.end.toInt().toString()
                                      ),
                                      activeColor: Colors.blueGrey,
                                      values: rangeValues,
                                      onChanged: (RangeValues newValue){
                                        setDialogState(() {
                                          rangeValues = newValue;
                                        });
                                      },
                                    ),
                                  ),
                                  Text(rangeValues.end.toInt().toString(), style: TextStyle(fontSize: 14.0, color: Colors.blueGrey),)
                                ],
                              )
                            )
                            : Container(),
                        (range == 'Under' || range == 'Over')
                            ? Container(
                              margin: EdgeInsets.symmetric(horizontal: 10.0),
                              child: TextFormField(
                                controller: _age1Controller,
                                maxLength: 2,
                                keyboardType: TextInputType.number,
                                style: TextStyle(fontSize: 16.0, color: Colors.black),
                                validator: (value){
                                  if (value.isEmpty) {
                                    return 'Please enter';
                                  }
                                  return null;
                                },
                                decoration: InputDecoration(
                                  labelText: range,
                                  labelStyle: TextStyle(fontSize: 16.0, color: Colors.black54,),
                                  counterText: "",
                                  suffixText: "years"
                                ),
                              ),
                            )
                            : Container(),
                        Container(
                          margin: EdgeInsets.only(top: 30.0),
                          alignment: Alignment.center,
                          child: MaterialButton(
                            onPressed: () {
                              if (_formKey.currentState.validate()) {
                                addChild(range, userType, _age1Controller.text, _age2Controller.text);
                                _formKey.currentState.reset();
                              }
                            },
                            color: Colors.blueGrey,
                            child: Text('Submit',
                              style: TextStyle(fontSize: 18.0, color: Colors.white,),),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              });
            });
  }


  int _value = 1;


  @override
  Widget build(BuildContext context) {
    // TODO: implement build

    return Scaffold(
      appBar: AppBar(
        title: Text("Create Event"),
      ),
      body: SingleChildScrollView(
        child: status == Status.SUCCESS
            ? Container(
          padding: EdgeInsets.all(20.0),
          child: Center(
            child: Text('Successful Add Event',
              style: TextStyle(fontSize: 18.0, color: Colors.blue),),
          ),
        )
            : Form(
              key: _formKey2,
              child: Column(
                children: <Widget>[
                  Container(
                    margin: EdgeInsets.only(top: 20.0),
                    padding: EdgeInsets.symmetric(horizontal: 20.0),
                    child: TextFormField(
                      controller: _nameController,
                      validator: (value){
                        if (value.isEmpty) {
                          return 'Please enter Name of the Event';
                        }
                        return null;
                      },
                      style: TextStyle(fontSize: 18.0, color: Colors.black,),
                      decoration: InputDecoration(
                        labelText: 'Event\'s Name',
                        labelStyle: TextStyle(fontSize: 18.0,
                          color: Colors.black54,),
                      ),
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.only(top: 10.0),
                    padding: EdgeInsets.symmetric(horizontal: 20.0),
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
                          return currentValue;
                        }
                      },
                      autovalidate: autoValidate,
                      validator: (date) => date == null ? 'Please enter date' : null,
                      //                          initialValue: initialValue,
                      onChanged: (date) => setState(() {
                        value = date;
                        changedCount++;
                      }),
                      onSaved: (date) => setState(() {
                        value = date;
                        savedCount++;
                      }),
                      decoration: InputDecoration(
                        labelText: 'Date & Time of Event',
                        labelStyle: TextStyle(fontSize: 18.0,
                          color: Colors.black54,),
                      ),
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.only(top: 10.0),
                    padding: EdgeInsets.symmetric(horizontal: 20.0),
                    child: TextFormField(
                      controller: _organizerController,
                      validator: (value){
                        if (value.isEmpty) {
                          return 'Please enter Organizer of the Event';
                        }
                        return null;
                      },
                      style: TextStyle(fontSize: 18.0, color: Colors.black,),
                      decoration: InputDecoration(
                        labelText: 'Organizer\'s Name',
                        labelStyle: TextStyle(fontSize: 18.0,
                          color: Colors.black54,),
                      ),
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.only(top: 10.0),
                    padding: EdgeInsets.symmetric(horizontal: 20.0),
                    child: TextFormField(
                      controller: _hostController,
                      validator: (value){
                        if (value.isEmpty) {
                          return 'Please enter Host of the Event';
                        }
                        return null;
                      },
                      style: TextStyle(fontSize: 18.0, color: Colors.black,),
                      decoration: InputDecoration(
                        labelText: 'Host\'s Name',
                        labelStyle: TextStyle(fontSize: 18.0,
                          color: Colors.black54,),
                      ),
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.only(top: 10.0),
                    padding: EdgeInsets.symmetric(horizontal: 20.0),
                    child: TextFormField(
                      controller: _locationController,
                      style: TextStyle(fontSize: 18.0, color: Colors.black),
                      validator: (value){
                        if (value.isEmpty) {
                          return 'Please enter location';
                        }
                        return null;
                      },
                      decoration: InputDecoration(
                        labelText: 'Location of Event',
                        labelStyle: TextStyle(fontSize: 18.0, color: Colors.black54),
                      ),
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.only(top: 10.0),
                    padding: EdgeInsets.symmetric(horizontal: 20.0),
                    child: Column(
                      children: <Widget>[
                        Row(
                          children: <Widget>[
                            Expanded(
                              child: Text(
                                'Recurring Event?',
                                style: TextStyle(fontSize: 18.0, color: Colors.black54),
                              ),
                            ),
                            Switch(
                                value: isChecked,
                                onChanged: _eventOneTime
                            )
                          ],
                        ),
                        isChecked
                            ? Container(
                              margin: EdgeInsets.only(bottom: 10.0),
                              child: Row(
                                children: <Widget>[
                                  Expanded(
                                    child: Text("Recurring every",
                                      style: TextStyle(fontSize: 18.0, color: Colors.black54),),
                                  ),
                                  Container(
                                    width: 75.0,
                                    child: TextFormField(
                                      keyboardType: TextInputType.number,
                                      maxLength: 3,
                                      controller: _recurringEveryController,
                                      style: TextStyle(fontSize: 18.0, color: Colors.black),
                                      validator: (value){
                                        if (value.isEmpty) {
                                          return 'Please enter Recurring';
                                        }
                                        return null;
                                      },
                                      decoration: InputDecoration(
                                          counterText: "",
                                          suffix: Text("days",style: TextStyle(color: Colors.black54, fontSize: 18.0),)
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            )
                            : Container()
                      ],
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.only(top: 10.0),
                    padding: EdgeInsets.symmetric(horizontal: 20.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        Text("Event is:", style: TextStyle(fontSize: 18.0, color: Colors.black54),),
                        Row(
                          children: <Widget>[
                            GestureDetector(
                              onTap: () => _eventPrivate(!isPrivate),
                              child: Text(
                                'Private',
                                style: TextStyle(fontSize: 18.0, color: Colors.black),
                              ),
                            ),
                            Radio(
                              value: 'isPrivate',
                              groupValue: _radioValue,
                              onChanged: radioButtonChanges,
                            ),
                            GestureDetector(
                              onTap: () => _eventPublic(!isPublic),
                              child: Text(
                                'Public',
                                style: TextStyle(fontSize: 18.0, color: Colors.black),
                              ),
                            ),
                            Radio(
                              value: 'isPublic',
                              groupValue: _radioValue,
                              onChanged: radioButtonChanges,
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                  _radioValue == 'isPrivate'
                      ? Container(
                      padding: EdgeInsets.symmetric(horizontal: 20.0),
                      child: isPrivate
                          ? Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Container(
                                child: TypeAheadField(
                                  textFieldConfiguration: TextFieldConfiguration(
                                    autofocus: true,
                                    decoration: InputDecoration(
                                      labelText: 'Manually invite people',
                                      labelStyle: TextStyle(fontSize: 18.0, color: Colors.black54
                                      ),
                                    ),
                                  ),
                                  suggestionsCallback: (pattern) async {
                                    Map response = await UserProvider.getUserSuggestions(pattern);
                                    if(response != null && response['users'] != null){
                                      List<User> users = (response["users"] as List).map((user){
                                        return User.fromJson(user);
                                      }).toList();
                                      return users;
                                    }
                                    return null;
                                  },
                                  itemBuilder: (context, User suggestion) {
                                    return ListTile(
                                      //leading: Icon(Icons.shopping_cart),
                                      title: Text("${suggestion.firstname} ${suggestion.lastname}"),
                                      subtitle: Text(suggestion.username),
                                    );
                                  },
                                  onSuggestionSelected: (suggestion) {
                                    this.setState((){
                                      users.add(suggestion);
                                    });
                                  },
                                ),
                              ),
                              Wrap(
                                children: users.map((user){
                                  return Container(
                                    padding: EdgeInsets.only(right: 2.0),
                                    child: Chip(
                                      label: Text("${user.firstname} ${user.lastname}"),
                                      onDeleted: (){
                                        this.setState((){
                                          users.remove(user);
                                        });
                                      },
                                    ),
                                  );
                                }).toList(),
                              )
                            ],
                          )
                          : null,
                      )
                      : Container(
                        margin: EdgeInsets.only(top: 10.0),
                        padding: EdgeInsets.symmetric(horizontal: 20.0),
                        child: isPublic
                            ? Container(
                              child: Row(
                                children: <Widget>[
                                  Expanded(
                                    child: Text(
                                      'Public Invites:',
                                      style: TextStyle(fontSize: 18.0, color: Colors.black54),
                                    ),
                                  ),
                                  Container(
                                    child: MaterialButton(
                                      onPressed: () {
                                        _asyncPublicInvite(context);
                                      },
                                      color: Colors.blueGrey,
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: <Widget>[
                                          Icon(Icons.add, color: Colors.white,),
                                          Text('Invite',
                                            style: TextStyle(fontSize: 18.0, color: Colors.white,),),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            )
                            : null,
                      ),
                  conditions.length>0
                      ? Container(
                        margin: EdgeInsets.only(top: 10.0, left: 10.0, right: 10.0),
                        padding: EdgeInsets.only(left: 20.0, right: 20.0, top: 10.0),

                        child: Row(
                          children: <Widget>[
                            Expanded(
                              child: Text("User",
                                textAlign: TextAlign.left,
                                style: TextStyle(fontSize: 16.0, color: Colors.black54),),
                            ),
                            Expanded(
                              flex:2,
                              child: Text("Range",
                                textAlign: TextAlign.center,
                                style: TextStyle(fontSize: 16.0, color: Colors.black54),),
                            ),
                            Expanded(
                              child: Text("Action",
                                textAlign: TextAlign.center,
                                style: TextStyle(fontSize: 16.0, color: Colors.black54),),
                            ),
                          ],
                        ),
                      )
                      : Container(),
                  Container(
                    margin: EdgeInsets.only(left: 10.0, right: 10.0),
                    padding: EdgeInsets.symmetric(horizontal: 20.0),
                    child: Column(
                      children: conditions.map((PublicInviteCondition publicInviteCondition){
                        var age = "";
                        if(publicInviteCondition.range ==  Range.Between) {
                          age = '${publicInviteCondition.ages[0]} - ${publicInviteCondition.ages[1]}';
                        }else if(publicInviteCondition.range == Range.Over){
                          age = "Over ${publicInviteCondition.ages[0]}";
                        }else if(publicInviteCondition.range == Range.Under){
                          age = "Under ${publicInviteCondition.ages[0]}";
                        }
                        return Container(

                          child: Row(
                            children: <Widget>[
                              Expanded(
                                child: Text(enumToString(publicInviteCondition.userType),
                                  textAlign: TextAlign.left,
                                style: TextStyle(fontSize: 16.0),
                              ),),
                              Expanded(
                                flex: 2,
                                child:Text('${enumToString(publicInviteCondition.range)} ($age)',
                                  textAlign: TextAlign.center,
                                style: TextStyle(fontSize: 16.0),
                              ),),
                              Expanded(
                                child: IconButton(
                                    icon: Icon(Icons.delete_forever, color: Colors.red,),
                                    onPressed: (){removeChild(publicInviteCondition);}),
                              )

                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  Container(
                    width: double.infinity,
                    margin: EdgeInsets.only(top: 30.0),
                    padding: EdgeInsets.symmetric(horizontal: 20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Container(
                          padding: EdgeInsets.only(bottom: 10.0),
                          child: Text("Neighbourhoods:", style: TextStyle(fontSize: 18.0, color: Colors.black54),),
                        ),
                        Container(
                          child: Wrap(
                                spacing: 10.0,
                                children: List<Widget>.generate(Neighborhood.values.length,(int index) {
                                  return ChoiceChip(
                                      label: Text(enumToString(Neighborhood.values[index])),
                                      selected: event.neighborhoods.indexOf(Neighborhood.values[index]) != -1,
                                      onSelected: (bool value) {
                                      setState(() {
                                            if(value){
                                                event.neighborhoods.add(Neighborhood.values[index]);
                                            }else{
                                                event.neighborhoods.remove(Neighborhood.values[index]);
                                            }
                                          });
                                        },
                                      );
                                    },
                                  ).toList(),
                                    )
                              ),
                        ],),
                  ),
                  Container(
                    alignment: Alignment.center,
                    margin: EdgeInsets.only(top: 20.0, bottom: 30.0),
                    child: RaisedButton(
                      onPressed:  status == Status.PENDING? null: () async{
                        //                      print(jsonEncode(event));
                        if(_formKey2.currentState.validate()){
                          event.name = _nameController.text;
                          event.organizer = _organizerController.text;
                          event.date = value;
                          event.host = _hostController.text;
                          event.location = _locationController.text;
                          event.isRecurring = isChecked;
                          event.recurringEvery = _recurringEveryController.text;
                          event.publicInvitationConditions = conditions;

                          this.setState((){
                            status = Status.PENDING;
                          });

                          Map response = await eventBloc.addEvent(event);
                          if(response["error"] != null){
                            this.setState((){
                              status = Status.ERROR;
                            });
                          } else {
                            this.setState((){
                              status = Status.SUCCESS;
                            });
                          }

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
                        child: status == Status.PENDING?
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            Text("Submit", style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                            ),
                            ),
                            Padding(padding: EdgeInsets.only(right: 5.0),),
                            SizedBox(
                              child: CircularProgressIndicator(
                                backgroundColor: Colors.white,
                                strokeWidth: 2.0,
                              ),
                              height: 15.0,
                              width: 15.0,
                            ),
                          ],
                        ): Container(
                          child: Text("Submit",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

      )
    );
  }
}