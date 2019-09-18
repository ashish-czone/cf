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
      }//Debug the choice in console
    });
  }

  String userType="Select";
  String range="Select";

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
                  content: Form(
                    key: _formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        DropdownButton<String>(
                          value: userType,
                          onChanged: (String newValue) {
                            setDialogState(() {
                              userType = newValue;
                            });
                          },
                          items: <String>['Select','Everyone','Adults', 'Kids', 'Men','Women', 'Moms','Dads', 'Couples', 'Singles']
                              .map<DropdownMenuItem<String>>((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(value),
                            );
                          })
                              .toList(),
                        ),
                        DropdownButton<String>(
                          value: range,
                          onChanged: (String newValue) {
                            setDialogState(() {
                              range = newValue;
                            });
                          },
                          items: <String>['Select','Between','Over', 'Under']
                              .map<DropdownMenuItem<String>>((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(value),
                            );
                          })
                              .toList(),
                        ),
                        range == 'Between'
                            ? Row(
                          children: <Widget>[
                            Expanded(
                              child: TextFormField(
                                controller: _age1Controller,
                                style: TextStyle(fontSize: 15.0, color: Colors.black, fontWeight: FontWeight.w500),
                                validator: (value){
                                  if (value.isEmpty) {
                                    return 'Please enter';
                                  }
                                  return null;
                                },
                                decoration: InputDecoration(
                                  labelText: 'min',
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
                                controller: _age2Controller,
                                style: TextStyle(fontSize: 15.0, color: Colors.black, fontWeight: FontWeight.w500),
                                validator: (value){
                                  if (value.isEmpty) {
                                    return 'Please enter';
                                  }
                                  return null;
                                },
                                decoration: InputDecoration(
                                  labelText: 'max',
                                  labelStyle: TextStyle(fontSize: 15.0, color: Colors.black54, fontWeight: FontWeight.w700),
                                  //hintText: 'Enter your First Name',
                                  //hintStyle: TextStyle(fontSize: 14.0, color: Colors.black54),
                                  isDense: true,

                                ),
                              ),
                              flex: 1,
                            ),
                          ],
                        )
                            : Container(),

                        (range == 'Under' || range == 'Over')
                            ? Row(
                              children: <Widget>[
                                Expanded(
                                  child: TextFormField(
                                    controller: _age1Controller,
                                    style: TextStyle(fontSize: 15.0, color: Colors.black, fontWeight: FontWeight.w500),
                                    validator: (value){
                                      if (value.isEmpty) {
                                        return 'Please enter';
                                      }
                                      return null;
                                    },
                                    decoration: InputDecoration(
                                      labelText: range,
                                      labelStyle: TextStyle(fontSize: 15.0, color: Colors.black54, fontWeight: FontWeight.w700),
                                      //hintText: 'Enter your First Name',
                                      //hintStyle: TextStyle(fontSize: 14.0, color: Colors.black54),
                                      isDense: true,

                                    ),
                                  ),
                                  flex: 1,
                                ),
                              ],
                            )
                            : Container(),

                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: RaisedButton(
                            child: Text("Submit"),
                            onPressed: () {
                              if (_formKey.currentState.validate()) {
                                addChild(range, userType, _age1Controller.text, _age2Controller.text);
                                _formKey.currentState.reset();
                              }
                            },
                          ),
                        )
                      ],
                    ),
                  ),
                );
              });
            });
  }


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
              style: TextStyle(fontSize: 20.0, color: Colors.blue),),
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
                      controller: _hostController,
                      validator: (value){
                        if (value.isEmpty) {
                          return 'Please enter Name of the Event';
                        }
                        return null;
                      },
                      style: TextStyle(fontSize: 20.0, color: Colors.black,),
                      decoration: InputDecoration(
                        labelText: 'Event\'s Name',
                        labelStyle: TextStyle(fontSize: 20.0,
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
                        labelStyle: TextStyle(fontSize: 20.0,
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
                      style: TextStyle(fontSize: 20.0, color: Colors.black,),
                      decoration: InputDecoration(
                        labelText: 'Organizer\'s Name',
                        labelStyle: TextStyle(fontSize: 20.0,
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
                          return 'Please enter Host of the Event';
                        }
                        return null;
                      },
                      style: TextStyle(fontSize: 20.0, color: Colors.black,),
                      decoration: InputDecoration(
                        labelText: 'Host\'s Name',
                        labelStyle: TextStyle(fontSize: 20.0,
                          color: Colors.black54,),
                      ),
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.only(top: 10.0),
                    padding: EdgeInsets.symmetric(horizontal: 20.0),
                    child: TextFormField(
                      controller: _locationController,
                      style: TextStyle(fontSize: 20.0, color: Colors.black),
                      validator: (value){
                        if (value.isEmpty) {
                          return 'Please enter location';
                        }
                        return null;
                      },
                      decoration: InputDecoration(
                        labelText: 'Location of Event',
                        labelStyle: TextStyle(fontSize: 20.0, color: Colors.black54),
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
                                style: TextStyle(fontSize: 20.0, color: Colors.black54),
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
                                      style: TextStyle(fontSize: 20.0, color: Colors.black54),),
                                  ),
                                  Container(
                                    width: 75.0,
                                    child: TextFormField(
                                      keyboardType: TextInputType.number,
                                      maxLength: 3,
                                      controller: _recurringEveryController,
                                      style: TextStyle(fontSize: 20.0, color: Colors.black),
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
                        Text("Event is:", style: TextStyle(fontSize: 20.0, color: Colors.black54),),
                        Row(
                          children: <Widget>[
                            GestureDetector(
                              onTap: () => _eventPrivate(!isPrivate),
                              child: Text(
                                'Private',
                                style: TextStyle(fontSize: 20.0, color: Colors.black),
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
                                style: TextStyle(fontSize: 20.0, color: Colors.black),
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
                      ? Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: isPrivate
                        ? Column(
                      children: <Widget>[
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Expanded(child: Text("Manually invite people:"), flex: 4),
                            Expanded(child: Column(
                              children: <Widget>[
                                TypeAheadField(
                                  textFieldConfiguration: TextFieldConfiguration(
                                    autofocus: true,
                                    //                                style: DefaultTextStyle.of(context).style.copyWith(
                                    //                                    fontStyle: FontStyle.italic
                                    //                                ),
                                    //                                decoration: InputDecoration(
                                    //                                    border: OutlineInputBorder()
                                    //                                )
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

                              ],
                            ), flex: 6),
                          ],
                        ),
                        Wrap(
                          children: users.map((user){
                            return Padding(
                              padding: const EdgeInsets.only(right: 2.0),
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
                    ) : null,
                      )
                      : Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: isPublic ? Row (
                      children: <Widget>[
                        Expanded(child: Text("Public Invites:"), flex: 4),
                        Expanded(
                          child: RaisedButton(
                            onPressed: () {
                              _asyncPublicInvite(context);
                            },
                            child: Text("new+"),

                          ),
                          flex: 6,
                        )
                      ],
                    )
                        : null,
                  ),
                  conditions.length>0
                      ? Container(
                    padding: EdgeInsets.symmetric(horizontal: 10.0),
                    child: Column(
                      children: <Widget>[
                        Padding(
                          padding: EdgeInsets.all(0.0),
                          child: Row(
                            children: <Widget>[
                              Expanded(
                                child: Text("User",
                                  style: TextStyle(fontSize: 15.0),),
                                flex: 1,
                              ),
                              Expanded(
                                child: Text("Range",
                                  style: TextStyle(fontSize: 15.0),),
                                flex:2,
                              ),
                              Expanded(
                                child: Text("Action",
                                  style: TextStyle(fontSize: 15.0),),
                                flex:1,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  )
                      : Container(),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 10.0),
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
                        return Row(
                          children: <Widget>[
                            Expanded( child: Text(enumToString(publicInviteCondition.userType),
                              style: TextStyle(fontSize: 15.0),
                            ), flex: 1,),
                            Expanded( child:Text('${enumToString(publicInviteCondition.range)} ($age)',
                              style: TextStyle(fontSize: 15.0),
                            ), flex: 2,),
                            Expanded( child: GestureDetector(onTap: (){
                              removeChild(publicInviteCondition);
                            }, child: Icon(Icons.remove_circle_outline),
                            ), flex: 1,),

                          ],
                        );
                      }).toList(),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 8.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Expanded(child: Padding(
                            padding: EdgeInsets.only(top: 16.0),
                            child: Text("Neighborhoods:")
                        ), flex: 4),
                        Expanded(child: Container(
                          height: 200,
                          child: ListView.builder(
                              itemCount: Neighborhood.values.length,
                              itemBuilder: (context, index){
                                return Row(
                                  children: <Widget>[
                                    Checkbox(
                                      value: event.neighborhoods.indexOf(Neighborhood.values[index]) != -1,
                                      onChanged: (bool value){
                                        setState(() {
                                          if(value){
                                            event.neighborhoods.add(Neighborhood.values[index]);
                                          }else{
                                            event.neighborhoods.remove(Neighborhood.values[index]);
                                          }

                                        });
                                      },),
                                    Text(enumToString(Neighborhood.values[index]))
                                  ],
                                );
                              }),
                        ), flex: 6,)

                      ],
                    ),
                  ),
                  Container(
                      child: Center(
                        child: RaisedButton(
                            child: status == Status.PENDING?
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: <Widget>[
                                Padding(
                                  padding: const EdgeInsets.only(right: 8.0),
                                  child: Text("Submit"),
                                ),
                                SizedBox(
                                  child: CircularProgressIndicator(
                                    backgroundColor: Colors.white,
                                  ),
                                  height: 20.0,
                                  width: 20.0,
                                ),
                              ],
                            ): Text("Submit"),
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
                            }
                        ),
                      )
                  )
                ],
              ),
            ),

      )
    );
  }
}