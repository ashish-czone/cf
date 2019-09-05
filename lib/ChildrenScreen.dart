import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'SpouseAndPartnerScreen.dart';
import 'RegisterContainer.dart';
import 'bloc/AuthBloc.dart';
import 'models/User.dart';
import 'MessagesScreen.dart';
import 'TabControllerWidget.dart';
import 'LoginScreen.dart';
import 'package:datetime_picker_formfield/datetime_picker_formfield.dart';


enum Status {
  PENDING,
  SUCCESS,
  ERROR
}
class ChildrenScreen extends StatefulWidget {

  final PageController pageController;

  ChildrenScreen({@required this.pageController});

  @override
  _ChildrenScreenState createState() => _ChildrenScreenState();

}


class _ChildrenScreenState extends State<ChildrenScreen> {

  Status status;

  List<Child> children = List();

  TextEditingController _firstNameController = TextEditingController();
  TextEditingController _lastNameController = TextEditingController();
  TextEditingController _ageController = TextEditingController();
  TextEditingController _dobController = TextEditingController();

  GlobalKey<FormState> _formKey7 = GlobalKey<FormState>();

  bool isChecked = true;
  String dropdownValues = 'Male';
  final format = DateFormat("yyyy-MM-dd HH:mm");
  final initialValue = DateTime.now();

  bool autoValidate = false;
  bool readOnly = true;
  bool showResetIcon = true;
  DateTime value = DateTime.now();
  int changedCount = 0;
  int savedCount = 0;

  bool isAddNew = true;
  final _formKey = GlobalKey<FormState>();

  void _eventAddNew(bool newValue) {
    setState(() {
      isAddNew = newValue;
    });
  }

  void _childrenLivingHome(bool newValue) {
    setState(() {
      isChecked = newValue;
    });
  }


  void addChild(){
    this.setState((){
      children.add(Child(
          firstname: _firstNameController.text,
          lastname: _lastNameController.text,
          age: _ageController.text,
          gender: dropdownValues,
          dob: value
      ));
    });
    Navigator.of(context).pop();
  }

  void removeChild(Child child){
    this.setState((){
      children.remove(child);
    });
  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        title: Text("Your Children (living at home)"),
      ),
      body: SingleChildScrollView(
        child: Form(
          key: _formKey7,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Container(
                padding: EdgeInsets.symmetric(horizontal: 15.0),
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
                                    onChanged: _childrenLivingHome,
                                  ),
                                  GestureDetector(
                                    onTap: () => _childrenLivingHome(!isChecked),
                                    child: const Text(
                                      'I have children living at home',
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
                padding: EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  children: <Widget>[
                    Padding(
                      padding: EdgeInsets.all(0.0),
                      child: Row(
                        children: <Widget>[
                          Expanded(
                            child: Text("Name",
                              style: TextStyle(fontSize: 18.0),),
                            flex: 1,
                          ),
                          Expanded(
                            child: Text("Gender",
                              style: TextStyle(fontSize: 18.0),),
                            flex: 1,
                          ),
                          Expanded(
                            child: Text("Age",
                              style: TextStyle(fontSize: 18.0),),
                            flex: 1,
                          ),
                          Expanded(
                            child: Text("DOB",
                              style: TextStyle(fontSize: 18.0),),
                            flex: 1,
                          ),
                          Expanded(
                            child: Text("Action",
                              style: TextStyle(fontSize: 18.0),),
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
                  children: children.map((Child child){
                    return Row(
                      children: <Widget>[
                        Expanded( child: Text(child.firstname+" "+child.lastname,
                          style: TextStyle(fontSize: 15.0),
                        ), flex: 1,),
                        Expanded( child:Text(child.gender,
                          style: TextStyle(fontSize: 15.0),
                        ), flex: 1,),
                        Expanded( child:Text(child.age,
                          style: TextStyle(fontSize: 15.0),
                        ), flex: 1,),
                        Expanded( child:Text(DateFormat.yMEd().add_jms().format(child.dob),
                          style: TextStyle(fontSize: 15.0),
                        ), flex: 1,),
                        GestureDetector(onTap: (){
                          removeChild(child);
                        }, child: Icon(Icons.remove_circle_outline),)
                      ],
                    );
                  }).toList(),
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(8.0),
                child: isAddNew ?
                Row (
                  children: <Widget>[
                    Expanded(
                      child: FlatButton(
                        onPressed: () {
                          showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return AlertDialog(
                                  title: Text('Add New Children',
                                    style: TextStyle(fontSize: 18.0, color: Colors.black, fontWeight: FontWeight.w500),
                                  ),
                                  content: Form(
                                    key: _formKey,
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: <Widget>[
                                        TextFormField(
                                            controller: _firstNameController,
                                            style: TextStyle(fontSize: 15.0, color: Colors.black, fontWeight: FontWeight.w500),

                                            decoration: InputDecoration(
                                              labelText: 'First Name',
                                              labelStyle: TextStyle(fontSize: 15.0, color: Colors.black54, fontWeight: FontWeight.w700),

                                              //hintText: 'Enter your First Name',
                                              //hintStyle: TextStyle(fontSize: 14.0, color: Colors.black54),
                                              isDense: true,

                                            ),
                                          ),
                                        TextFormField(
                                            controller: _lastNameController,
                                            style: TextStyle(fontSize: 15.0, color: Colors.black, fontWeight: FontWeight.w500),

                                            decoration: InputDecoration(
                                              labelText: 'Last Name',
                                              labelStyle: TextStyle(fontSize: 15.0, color: Colors.black54, fontWeight: FontWeight.w700),
                                              //hintText: 'Enter your First Name',
                                              //hintStyle: TextStyle(fontSize: 14.0, color: Colors.black54),
                                              isDense: true,

                                            ),
                                          ),
                                        Container(
                                          padding: EdgeInsets.symmetric(horizontal: 0.0),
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
                                        TextFormField(
                                          controller: _ageController,
                                          style: TextStyle(fontSize: 20.0, color: Colors.black, fontWeight: FontWeight.w500),

                                          decoration: InputDecoration(
                                            labelText: 'Age',
                                            labelStyle: TextStyle(fontSize: 15.0, color: Colors.black54, fontWeight: FontWeight.w700),
                                            //hintText: 'Enter your First Name',
                                            //hintStyle: TextStyle(fontSize: 14.0, color: Colors.black54),
                                            isDense: true,

                                          ),
                                        ),
//                                        TextFormField(
//                                          controller: _dobController,
//                                          style: TextStyle(fontSize: 20.0, color: Colors.black, fontWeight: FontWeight.w500),
//
//                                          decoration: InputDecoration(
//                                            labelText: 'DOB',
//                                            labelStyle: TextStyle(fontSize: 15.0, color: Colors.black54, fontWeight: FontWeight.w700),
//                                            //hintText: 'Enter your First Name',
//                                            //hintStyle: TextStyle(fontSize: 14.0, color: Colors.black54),
//                                            isDense: true,
//
//                                          ),
//                                        ),
                                        Padding(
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
//                                                  initialValue: initialValue,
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
                                        Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: RaisedButton(
                                            child: Text("Submit"),
                                            onPressed: () {
                                                addChild();
                                                _formKey.currentState.reset();
                                            },
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                );
                              });
                        },
                        child: Row(
                          children: <Widget>[
                            Text('Add New',
                              style: TextStyle(fontSize: 18.0, color: Colors.black, fontWeight: FontWeight.w500),),
                            Icon(Icons.add),
                          ],
                        ),

                      ),
                    )
                  ],
                )
                    : null,
              ),

              Container(
                padding: EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    Padding(
                      padding: const EdgeInsets.only(top:10.0),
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
                  onPressed: () async{


                    if(_formKey7.currentState.validate()){
                      final MyInheritedWidgetState state = MyInheritedWidget.of(context);
                      state.user.children = children;
                      this.setState((){
                        status = Status.PENDING;
                      });
                      Map<String, dynamic> response = await authBloc.register(state.user);
                      if(response['error'] != null){
                        setState(() {
                          status = Status.ERROR;
                        });
                      }else{
                        Navigator.push(context, MaterialPageRoute(builder: (context) => TabControllerWidget()));
                      }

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
                      child: status == Status.PENDING?
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          Padding(
                            padding: const EdgeInsets.only(right: 8.0),
                            child: Text("Finish"),
                          ),
                          SizedBox(
                            child: CircularProgressIndicator(
//                              backgroundColor: Colors.white,
                            ),
                            height: 20.0,
                            width: 20.0,
                          ),
                        ],
                      ): Text("Finish"),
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