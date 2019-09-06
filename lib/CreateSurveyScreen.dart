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
  final _formKey1 = GlobalKey<FormState>();
  final _formKey2 = GlobalKey<FormState>();
  final _formKey3 = GlobalKey<FormState>();


  TextEditingController _questionController = TextEditingController();
  TextEditingController _multipleAnswerController = TextEditingController();
  TextEditingController _freeTextController = TextEditingController();

  Status status;

  @override
  void initState() {
    setState(() {
      _radioValue = "isPublic";
    });
    super.initState();
  }


  List<Choice> choices = List();

  Survey survey = Survey();

  bool isChecked = false;
  bool toggle = false;

  void addChild(){
    this.setState((){
      choices.add(Choice(
        name: _multipleAnswerController.text
      ));
    });
//    Navigator.of(context).pop();
  }


  void removeChild(Choice choice){
    this.setState((){
      choices.remove(choice);
    });
  }

  String _radioValue; //Initial definition of radio button value
  String choice;
  String dropdownValues;


  @override
  Widget build(BuildContext context) {
    // TODO: implement build

    return Scaffold(
        appBar: AppBar(
          title: Text("Create New Survey"),
        ),
        body: SingleChildScrollView(
          child: status == Status.SUCCESS ? Text('Successful Add Survey') : Form(
            key: _formKey,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Row(
                      children: <Widget>[
                        Expanded(
                          child: Text("Question:"),
                          flex: 4,
                        ),
                        Expanded(
                          child: TextFormField(
                            controller: _questionController,
                            style: TextStyle(fontSize: 20.0, color: Colors.black, fontWeight: FontWeight.w500),
                            validator: (value){
                              if (value.isEmpty) {
                                return 'Please enter question';
                              }
                              return null;
                            },
                          ),
                          flex: 6,
                        )

                      ],
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Row(
                      children: <Widget>[
                        Expanded(child: Text("Answer: "), flex: 1,),
                        DropdownButton<String>(
                            value: dropdownValues,
                            onChanged: (String newValue) {
                              setState(() {
                                dropdownValues = newValue;
                              });
                            },
                            items: <String>['SingleSelect','MultipleSelect', 'FreeText']
                                .map<DropdownMenuItem<String>>((String value) {
                              return DropdownMenuItem<String>(
                                value: value,
                                child: Text(value)
                              );
                            })
                                .toList(),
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
                                child: Text("Choice",
                                  style: TextStyle(fontSize: 15.0),),
                                flex: 1,
                              ),
                              Expanded(
                                child: Text("Action",
                                  style: TextStyle(fontSize: 15.0),),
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
                      children: choices.map((Choice choice){
                        return Row(
                          children: <Widget>[
                            Expanded( child: Text(choice.name,
                              style: TextStyle(fontSize: 15.0),
                            ), flex: 1,),
                            GestureDetector(onTap: (){
                              removeChild(choice);
                            }, child: Icon(Icons.remove_circle_outline),),
                            dropdownValues == 'MultipleSelect' ? GestureDetector(onTap: (){
                              this.setState((){
                                dropdownValues = 'MultipleSelect';
                              });
                            }, child: Icon(Icons.add),) : Container(),
                          ],
                        );
                      }).toList(),
                    ),
                  ),

                  dropdownValues == 'MultipleSelect' ? AlertDialog(
                    title: Text(dropdownValues),
                    content: Form(
                      key: _formKey1,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          TextFormField(
                            controller: _multipleAnswerController,
                            decoration: InputDecoration(
                              labelText: 'Answer',
                              isDense: true,
                            ),
                            validator: (value) {
                              if (value.isEmpty) {
                                return 'Please answer';
                              }
                              return null;
                            },
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: RaisedButton(
                              child: Text("Submit"),
                              onPressed: () {
                                addChild();
                                _formKey1.currentState.reset();
                              },
                            ),
                          )
                        ],
                      ),
                    ),

                  ) : Container(),

                  dropdownValues == 'SingleSelect' ? AlertDialog(
                    title: Text(dropdownValues),
                    content: Form(
                      key: _formKey2,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          TextFormField(
                            controller: _multipleAnswerController,
                            validator: (value) {
                              if (value.isEmpty) {
                                return 'Please answer';
                              }
                              return null;
                            },
                            decoration: InputDecoration(
                              labelText: 'Answer',
                              isDense: true,

                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: RaisedButton(
                              child: Text("Submit"),
                              onPressed: () {
                                addChild();
                                _formKey2.currentState.reset();
                              },
                            ),
                          )
                        ],
                      ),
                    ),

                  ) : Container(),

                  dropdownValues == 'FreeText' ? AlertDialog(
                    title: Text(dropdownValues),
                    content: Form(
                      key: _formKey3,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          TextFormField(
                            controller: _multipleAnswerController,
                            validator: (value) {
                              if (value.isEmpty) {
                                return 'Please answer';
                              }
                              return null;
                            },
                            decoration: InputDecoration(
                              labelText: 'Answer',
                              isDense: true,

                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: RaisedButton(
                              child: Text("Submit"),
                              onPressed: () {
                                addChild();
                                _formKey3.currentState.reset();
                              },
                            ),
                          )
                        ],
                      ),
                    ),

                  ) : Container(),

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
                          onPressed: status == Status.PENDING? null: () async {
                            if (_formKey.currentState.validate()) {
                              this.setState((){
                                status = Status.PENDING;
                              });
                              survey.question = _questionController.text;
                              survey.choices = choices;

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
                        ),
                      )
                  )
                ],
              ),
            ),
          ),

        )
    );
  }
}