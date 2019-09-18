import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'SpouseAndPartnerScreen.dart';
import 'RegisterContainer.dart';
import 'bloc/AuthBloc.dart';
import 'models/User.dart';
import 'MessagesScreen.dart';
import 'TabControllerWidget.dart';
import 'LoginSuccessScreen.dart';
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

  GlobalKey<FormState> _formKey7 = GlobalKey<FormState>();

  bool isChecked = true;
  String dropdownValues = 'Male';
  final format = DateFormat("yyyy-MM-dd");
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
  }

  void removeChild(Child child){
    this.setState((){
      children.remove(child);
    });
  }

  Future<String> _asyncChildren(BuildContext context) async {
    return showDialog<String>(
        context: context,
        builder: (BuildContext context) {
          return StatefulBuilder(builder: (context, setDialogState){
            return AlertDialog(
              title: Text('Add New Child',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 20.0,
                    color: Colors.black),
              ),
              content: Form(
                key: _formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Container(
                      child: TextFormField(
                        controller: _firstNameController,
                        style: TextStyle(fontSize: 16.0, color: Colors.black),
                        maxLength: 16,
                        textCapitalization: TextCapitalization.words,
                        validator: (value){
                          if (value.isEmpty) {
                            return 'Please Enter First Name';
                          }
                          return null;
                        },
                        decoration: InputDecoration(
                          labelText: 'First Name',
                          labelStyle: TextStyle(fontSize: 16.0, color: Colors.black54),
                          counterText: ""
                        ),
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.only(top: 5.0),
                      child: TextFormField(
                        controller: _lastNameController,
                        style: TextStyle(fontSize: 16.0, color: Colors.black),
                        maxLength: 16,
                        textCapitalization: TextCapitalization.words,
                        validator: (value){
                          if (value.isEmpty) {
                            return 'Please Enter Last Name';
                          }
                          return null;
                        },
                        decoration: InputDecoration(
                          labelText: 'Last Name',
                          labelStyle: TextStyle(fontSize: 16.0, color: Colors.black54),
                          counterText: ""
                        ),
                      ),
                    ),

                    Container(
                        margin: EdgeInsets.only(top: 10.0),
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
                                  icon: Icon(Icons.arrow_drop_down,),
                                  value: dropdownValues,
                                  onChanged: (String newValue) {
                                    setState(() {
                                      dropdownValues = newValue;
                                    });
                                  },
                                  items: <String>['Male','Female'].map<DropdownMenuItem<String>>((String value) {
                                    return DropdownMenuItem<String>(
                                        value: value,
                                        child: Container(
                                          child: Text(value, style: TextStyle(fontSize: 16.0),),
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
                      margin: EdgeInsets.only(top: 5.0),
                      child: TextFormField(
                        keyboardType: TextInputType.number,
                        maxLength: 2,
                        controller: _ageController,
                        style: TextStyle(fontSize: 16.0, color: Colors.black),
                        validator: (value){
                          if (value.isEmpty) {
                            return 'Please Enter Age';
                          }
                          return null;
                        },
                        decoration: InputDecoration(
                          counterText: "",
                          labelText: 'Age',
                          labelStyle: TextStyle(fontSize: 16.0, color: Colors.black54),
                        ),
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.only(top: 5.0),
                      child: DateTimeField(
                        format: format,
                        onShowPicker: (context, currentValue) async {
                          final childrenDob = await showDatePicker(
                              context: context,
                              firstDate: DateTime(1900),
                              initialDate: currentValue ?? DateTime.now(),
                              lastDate: DateTime(2100));
                          this.setState((){
                            value = childrenDob;
                          });
                          return childrenDob;
                        },
                        validator: (date) => date == null ? 'Please Enter DOB' : null,
                        style: TextStyle(fontSize: 16.0, color: Colors.black,),
                        decoration: InputDecoration(
                          labelText: 'Date of Birth',
                          labelStyle: TextStyle(fontSize: 16.0, color: Colors.black54),
                        ),
                      ),

                    ),
                    Container(
                      margin: EdgeInsets.only(top: 10.0),
                      child: MaterialButton(
                        onPressed: (){
                          if (_formKey.currentState.validate()) {
                            addChild();
                            Navigator.of(context).pop();
                            _formKey.currentState.reset();
                          }
                        },
                        shape: StadiumBorder(),
                        color: Colors.blueGrey,
                        child: Text('Submit', style: TextStyle(fontSize: 16.0, color: Colors.white),),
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
        title: Text("Details of Children (Living at Home)"),
      ),
      body: SingleChildScrollView(
        child: Form(
          key: _formKey7,
          child: Column(
            children: <Widget>[
              Container(
                margin: EdgeInsets.only(top: 20.0),
                padding: EdgeInsets.symmetric(horizontal: 20.0),
                child: Row(
                  children: <Widget>[
                    Expanded(
                      child: GestureDetector(
                        onTap: () => _childrenLivingHome(!isChecked),
                        child: Text(
                          'I have children/s living at home',
                          style: TextStyle(fontSize: 20.0),
                        ),
                      ),
                    ),
                    Checkbox(
                      value: isChecked,
                      onChanged: _childrenLivingHome,
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 20.0),
                child: Row(
                  children: <Widget>[
                    Expanded(
                      flex: 3,
                      child: Text("Full Name",
                        textAlign: TextAlign.left,
                        style: TextStyle(fontSize: 18.0),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                        child: Text("Gender",
                          textAlign: TextAlign.left,
                          style: TextStyle(fontSize: 18.0),),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text("Age",
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 18.0),),
                    ),
                    Expanded(
                      flex: 2,
                      child: Text("DOB",
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 18.0),),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text("Action",
                        textAlign: TextAlign.right,
                        style: TextStyle(fontSize: 18.0),),
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 20.0),
                margin: EdgeInsets.only(bottom: 10.0),
                child: Column(
                  children: children.map((Child child){
                    return Row(
                      children: <Widget>[
                        Expanded(
                          flex: 3,
                          child: Text(child.firstname+" "+child.lastname,
                            textAlign: TextAlign.left,
                            style: TextStyle(fontSize: 16.0),
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child:Text(child.gender,
                            textAlign: TextAlign.left,
                            style: TextStyle(fontSize: 16.0),
                          ),
                        ),
                        Expanded(
                            flex: 1,
                            child:Text(child.age,
                              textAlign: TextAlign.center,
                            style: TextStyle(fontSize: 16.0),
                          )
                        ),
                        Expanded(
                            flex: 2,
                            child:Text(DateFormat.yMd('en_US').format(child.dob),
                              textAlign: TextAlign.center,
                            style: TextStyle(fontSize: 16.0),
                          )
                        ),
                        Expanded(
                          flex: 1,
                          child: IconButton(
                              icon: Icon(Icons.delete_forever, color: Colors.red,),
                              onPressed: (){removeChild(child);}),
                        )
                      ],
                    );
                  }).toList(),
                ),
              ),
              Container(
                child: isAddNew
                    ? MaterialButton(
                        onPressed: () {
                          _asyncChildren(context);
                        },
                        color: Colors.blueGrey,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            Icon(Icons.add, color: Colors.white,),
                            Text('Add Child',
                              style: TextStyle(fontSize: 18.0, color: Colors.white,),),
                          ],
                        ),
                      )
                    : null,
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
                        Navigator.push(context, MaterialPageRoute(builder: (context) => LoginSuccessScreen()));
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
                    child: status == Status.PENDING
                        ? Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            mainAxisSize: MainAxisSize.min,
                            children: <Widget>[
                              Padding(
                                padding: EdgeInsets.only(right: 8.0),
                                child: Text("Finish",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 20,
                                  ),
                                ),
                              ),
                              SizedBox(
                                child: CircularProgressIndicator(
                                  backgroundColor: Colors.white,
                                  strokeWidth: 2.0,
                                ),
                                height: 15.0,
                                width: 15.0,
                              ),
                            ],
                          )
                        : Text("Finish",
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