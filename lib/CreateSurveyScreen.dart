import 'package:flutter/material.dart';
import 'models/Event.dart';
import 'dart:convert';
import 'package:cf/bloc/SurveyBloc.dart';
import 'package:cf/models/Survey.dart';
import 'TabControllerWidget.dart';

enum Status{
  PENDING,
  SUCCESS,
  ERROR
}

class CreateSurveyScreen extends StatefulWidget {
  CreateSurveyScreen({Key key}) : super(key: key);

  @override
  _CreateSurveyScreenState createState() => _CreateSurveyScreenState();
}

class _CreateSurveyScreenState extends State<CreateSurveyScreen> {

  final _formKey = GlobalKey<FormState>();


  TextEditingController _questionController = TextEditingController();
  List<TextEditingController> _multipleAndSingleAnswerControllers = List();

  Status status;

  List<Choice> choices = List();

  Survey survey = Survey();

  bool isChecked = false;
  bool toggle = false;

  void addChild(){
    _multipleAndSingleAnswerControllers.add(TextEditingController());
    this.setState((){
      choices.add(Choice(
        text: _multipleAndSingleAnswerControllers.last.text
      ));
    });
  }


  void removeChild(Choice choice){
    _multipleAndSingleAnswerControllers.removeAt(choices.indexOf(choice));
    this.setState((){
      choices.remove(choice);
    });
  }

//  String choice;
  String dropdownValues;


  @override
  Widget build(BuildContext context) {
    // TODO: implement build

    return Scaffold(
        appBar: AppBar(
          title: Text("Create Survey"),
        ),
        body: SingleChildScrollView(
          child: status == Status.SUCCESS
              ? Center( child: Text('Successful Added Survey', style: TextStyle(color: Colors.green),),)
              : Form(
                key: _formKey,
                child: Column(
                  children: <Widget>[
                    Container(
                      margin: EdgeInsets.only(top: 20.0),
                      padding: EdgeInsets.symmetric(horizontal: 20.0),
                      child: TextFormField(
                        textCapitalization: TextCapitalization.sentences,
                        controller: _questionController,
                        validator: (value){
                          if (value.isEmpty) {
                            return 'Please Enter Question';
                          }
                          return null;
                        },
                        style: TextStyle(fontSize: 18.0,
                          color: Colors.black,
                        ),
                        decoration: InputDecoration(
                          labelText: 'Question',
                          labelStyle: TextStyle(fontSize: 18.0,
                            color: Colors.black54,),
                        ),
                      ),
                    ),

                    Container(
                        margin: EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
                        decoration: BoxDecoration(
                            border: Border(bottom: BorderSide(color: Colors.grey, width: 1.0))
                        ),
                        child: Row(
                          children: <Widget>[
                            Expanded(
                              child: DropdownButtonHideUnderline(
                                child: DropdownButton<String>(
                                  isExpanded: true,
                                  hint: Text("Answer type",
                                    style: TextStyle(
                                      fontSize: 18.0,
                                      color: Colors.black54,
                                    ),
                                  ),
                                  icon: Icon(Icons.arrow_drop_down, size: 35.0,),
                                  value: dropdownValues,
                                  onChanged: (String newValue) {
                                    setState(() {
                                      dropdownValues = newValue;
                                    });
                                  },
                                  items: <String>['Free Text', 'Single Selection', 'Multiple Selection'].map<DropdownMenuItem<String>>((String value) {
                                    return DropdownMenuItem<String>(
                                        value: value,
                                        child: Text(value, style: TextStyle(fontSize: 18.0),),
                                    );
                                  })
                                      .toList(),
                                ),
                              ),
                            )
                          ],
                        )
                    ),
                    (dropdownValues == 'Single Selection' || dropdownValues == 'Multiple Selection')
                        ? Container(
                            padding: EdgeInsets.symmetric(horizontal: 20.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: <Widget>[
                                Container(
                                  child: Text("Choice/s", style: TextStyle(fontSize: 18.0)),
                                ),
                                Container(
                                  child: MaterialButton(
                                    onPressed: () {
                                      addChild();
                                    },
                                    color: Colors.blueGrey,
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: <Widget>[
                                        Icon(Icons.add, color: Colors.white,),
                                        Text('Add Options',
                                          style: TextStyle(fontSize: 18.0, color: Colors.white,),),
                                      ],
                                    ),
                                  ),
                                )
                              ],
                            ),
                          )
                        : Container(),
                    (dropdownValues == 'Single Selection' || dropdownValues == 'Multiple Selection')
                        ? Container(
                            padding: EdgeInsets.symmetric(horizontal: 20.0),
                            child: Column(
                              children: choices.map((Choice choice){
                                int index = choices.indexOf(choice);
                                return Container(
                                  margin: EdgeInsets.only(top: 10.0),
                                  child: TextFormField(
                                    controller: _multipleAndSingleAnswerControllers[index],
                                    validator: (value) {
                                      if (value.isEmpty) {
                                        return 'Please Enter Option';
                                      }
                                      return null;
                                    },
                                    style: TextStyle(fontSize: 18.0),
                                    decoration: InputDecoration(
                                      labelText: 'Option',
                                      labelStyle: TextStyle(fontSize: 18.0),
                                      isDense: true,
                                      suffixIcon: IconButton(
                                          icon: Icon(Icons.delete_forever, color: Colors.red, size: 30.0,),
                                          padding: EdgeInsets.only(left: 20.0),
                                          onPressed: (){removeChild(choice);}),
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                          )
                        : Container(),

                    Container(
                      alignment: Alignment.centerRight,
                      margin: EdgeInsets.only(top: 20.0, right: 20.0, bottom: 30.0),
                      child: RaisedButton(
                        onPressed:
                          status == Status.PENDING ? null: () async {
                            if (_formKey.currentState.validate()) {
                              this.setState((){
                                status = Status.PENDING;
                              });
                              survey.question = _questionController.text;
                              survey.choices = _multipleAndSingleAnswerControllers.map((controller){
                                return Choice(text: controller.text);
                              }).toList();
                              survey.questionType = dropdownValues;

                              var response = await surveyBloc.addSurvey(survey);
                              if(response["error"] != null){
                                this.setState((){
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