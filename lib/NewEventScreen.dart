import 'package:flutter/material.dart';


class NewEventScreen extends StatefulWidget {
  NewEventScreen({Key key}) : super(key: key);

  @override
  _NewEventScreenState createState() => _NewEventScreenState();
}

class _NewEventScreenState extends State<NewEventScreen> {

  final _formKey = GlobalKey<FormState>();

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

  bool washParkEast = false;
  bool washParkWest = false;
  bool plattPark = false;
  bool bonnieBrae = false;
  bool corryMerill = false;
  bool dCC = false;

  String dropdownValue = 'Everyone';

  String dropdownValues = 'Between';


  Widget checkbox(String title, bool boolValue) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        Text("Neighborhoods:"),
        Text(title),
        Checkbox(
          value: boolValue,
          onChanged: (bool value) {
            /// manage the state of each value
            setState(() {
              switch (title) {
                case "WashParkEast":
                  washParkEast = value;
                  break;
                case "WashParkWest":
                  washParkWest = value;
                  break;
                case "PlattPark":
                  plattPark = value;
                  break;
                case "BonnieBrae":
                  bonnieBrae = value;
                  break;
                case "CorryMerill":
                  corryMerill = value;
                  break;
                case "DCC":
                  dCC = value;
                  break;
              }
            });
          },
        )
      ],
    );
  }

  TextEditingController nameController = TextEditingController();
  TextEditingController organizerController = TextEditingController();
  TextEditingController hostController = TextEditingController();
  TextEditingController locationController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    // TODO: implement build

    return Scaffold(
      appBar: AppBar(
        title: Text("Setup a New Event"),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
//              Padding(
//                padding: const EdgeInsets.only(
//                    top: 30.0,
//                    bottom: 20.0
//                ),
//                child: Text('New Event Setup',style: TextStyle(
//                  fontWeight: FontWeight.bold,
//                  fontSize: 25.0,
//                ),
//                  textAlign: TextAlign.center,),
//              ),

              Padding(
                padding: EdgeInsets.all(8.0),
                child: Row(
                  children: <Widget>[
                    Expanded(
                        child: Text("Name:"),
                      flex: 4,
                    ),
                    Expanded(
                        child: TextField(
                            controller: nameController,
                            onChanged: (v) => nameController.text = v,
                            decoration: InputDecoration(
                            )),
                      flex: 6,
                    )

                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.all(8.0),
                child: Row(
                  children: <Widget>[
                    Expanded(
                      child: Text("Date:"),
                      flex: 4,
                    ),
                    Expanded(
                      child: Text("Friday 8/16, 7:00 pm"),
                      flex: 6,
                    )

                  ],
                ),
              ),


              Padding(
                padding: EdgeInsets.all(8.0),
                child: Row(
                  children: <Widget>[
                    Expanded(
                        child: Text("Organizer:"),
                      flex: 4,
                    ),
                     Expanded(child: TextField(
                            controller: organizerController,
                            onChanged: (v) => organizerController.text = v,
                            decoration: InputDecoration(
                            )),
                       flex: 6,
                    )

                  ],
                ),
              ),

              Padding(
                padding: EdgeInsets.all(8.0),
                child: Row(
                  children: <Widget>[
                    Expanded(
                        child: Text("Host:"),
                      flex: 4,
                    ),
                    Expanded(child: TextField(
                            controller: hostController,
                            onChanged: (v) => hostController.text = v,
                            decoration: InputDecoration(
                            )),
                      flex: 6,
                    )

                  ],
                ),
              ),

              Padding(
                padding: EdgeInsets.all(8.0),
                child: Row(
                  children: <Widget>[
                    Expanded(
                        child: Text("Location:"),
                      flex: 4,
                    ),
                    Expanded(child: TextField(
                            controller: locationController,
                            onChanged: (v) => locationController.text = v,
                            decoration: InputDecoration(
                            )),
                      flex: 6,
                    )

                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.only(top: 50.0, left: 8.0, right: 8.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Expanded(child: Padding(
                      padding: const EdgeInsets.only(top: 16.0),
                      child: Text("Event is:"),
                    ),
                    flex: 4,),
                    Expanded(child: Column(
                      children: <Widget>[
                        Row(
                          children: <Widget>[
                            
                            GestureDetector(
                              onTap: () => _eventOneTime(!isChecked),
                              child: const Text(
                                'Recurring',
                              ),
                            ),
                            Checkbox(
                              value: isChecked,
                              onChanged: _eventOneTime,
                            ),
                          ],
                        ),
                        isChecked?Row(
                          children: <Widget>[
                            Text("Recurring Every: "),
                            Expanded(child: TextField(

                            ))
                          ],
                        ):Container()
                      ],
                    ),
                    flex: 6
                      ),

                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Row(

                  children: <Widget>[
                    Expanded(child: Text("Event is:"), flex: 4,),
                    Expanded(child: Row(
                      children: <Widget>[
                        GestureDetector(
                          onTap: () => _eventPrivate(!isPrivate),
                          child: const Text(
                            'Private',
                          ),
                        ),
                        Radio(
                          value: isPrivate,
                          onChanged: _eventPrivate,
                        ),

                        GestureDetector(
                          onTap: () => _eventPublic(!isPublic),
                          child: const Text(
                            'Public',
                          ),
                        ),
                        Radio(
                          value: isPublic,
                          onChanged: _eventPublic,
                        ),
                      ],
                    ),
                      flex: 6,
                    )
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(8.0),
                child: isPrivate ? Row(
                  children: <Widget>[
                    Expanded(child: Text("Private Invites:"), flex: 4),
                    Expanded(child: Text("Manually invite people"), flex: 6),
                  ],
                ) : null,
              ),

//            Padding(
//              padding: const EdgeInsets.only(left: 10.0),
//              child: isPublic ? Row(
//                children: <Widget>[
//                  Expanded(child: Text("Public Invites:")),
//                  new RaisedButton(
//                    padding: const EdgeInsets.all(8.0),
//                    textColor: Colors.white,
//                    color: Colors.blue,
//                    onPressed: () => setState(() => isToggle = !isToggle),
//                    child: new Text("new+"),
//                  ),
//                ],
//              ) : null,
//            ),

              Padding(
                padding: const EdgeInsets.all(8.0),
                child: isPublic ? Row (
                  children: <Widget>[
                    Expanded(child: Text("Public Invites:"), flex: 4),

                    Expanded(
                        child: RaisedButton(
                        onPressed: () {
                          showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return AlertDialog(
                                  content: Form(
                                    key: _formKey,
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: <Widget>[
                                        DropdownButton<String>(
                                          value: dropdownValue,
                                          onChanged: (String newValue) {
                                            setState(() {
                                              dropdownValue = newValue;
                                            });
                                          },
                                          items: <String>['Everyone', 'Adults All', 'Kids All', 'Men','Women', 'Moms','Dads', 'Couples', 'Singles']
                                              .map<DropdownMenuItem<String>>((String value) {
                                            return DropdownMenuItem<String>(
                                              value: value,
                                              child: Text(value),
                                            );
                                          })
                                              .toList(),
                                        ),


                                        DropdownButton<String>(
                                          value: dropdownValues,
                                          onChanged: (String newValue) {
                                            setState(() {
                                              dropdownValues = newValue;
                                            });
                                          },
                                          items: <String>['Between', 'Over', 'Under']
                                              .map<DropdownMenuItem<String>>((String value) {
                                            return DropdownMenuItem<String>(
                                              value: value,
                                              child: Text(value),
                                            );
                                          })
                                              .toList(),
                                        ),

                                        Padding(
                                          padding: EdgeInsets.all(8.0),
                                          child: TextFormField(),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: RaisedButton(
                                            child: Text("Submitß"),
                                            onPressed: () {
                                              if (_formKey.currentState.validate()) {
                                                _formKey.currentState.save();
                                              }
                                            },
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                );
                              });
                        },
                        child: Text("new+"),

                    ),
                      flex: 6,
                    )
                  ],
                )
                : null,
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
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Row(
                            children: <Widget>[
                              Checkbox(value: true, onChanged: (value){},),
                              Text("WashParkEast")
                            ],
                          ),
                          Row(
                            children: <Widget>[
                              Checkbox(value: true, onChanged: (value){},),
                              Text("WashParkEast")
                            ],
                          ),
                          Row(
                            children: <Widget>[
                              Checkbox(value: true, onChanged: (value){},),
                              Text("WashParkEast")
                            ],
                          )
                        ],
                      ),
                      flex: 6,
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      )
    );
  }
}