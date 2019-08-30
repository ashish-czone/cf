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


  List<Survey> children = List();

  Survey survey = Survey();

  bool isChecked = false;

  void addChild(){
    this.setState((){
      children.add(Survey(
        answer: _multipleAnswerController.text
      ));
    });
  }


  void removeChild(Survey survey){
    this.setState((){
      children.remove(survey);
    });
  }

  String _radioValue; //Initial definition of radio button value
  String choice;
  String dropdownValues = 'FreeText';


  void radioButtonChanges(String value) {
    setState(() {
      _radioValue = value;
      switch (value) {
        case 'value':
          choice = value;
          break;
        default:
          choice = null;
      }//Debug the choice in console
    });
  }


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
                        Expanded(
                          child: DropdownButton<String>(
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

//                Center(
//                  child:
//                    if(dropdownValues == "FreeText"){
//                      new Container();
//                    }else{
//                      new Container();
//                    }
//                  ),

                  Padding(
                    padding: EdgeInsets.all(0.0),
                    child: Row(
                      children: <Widget>[
                        Expanded(
                          child: Text("Free Text:"),
                          flex: 4,
                        ),
                        Expanded(
                          child: TextFormField(
                            controller: _multipleAnswerController,
                            validator: (value){
                              if (value.isEmpty) {
                                return 'Please enter free text';
                              }
                              return null;
                            },
                          ),
                          flex: 6,
                        )

                      ],
                    ),
                  ),

//                  if(dropdownValues == 'FreeText'){},

//                  Container(
//                    padding: EdgeInsets.symmetric(horizontal: 20.0),
//                    child: Column(
//                      children: <Widget>[
//                        Padding(
//                          padding: EdgeInsets.all(0.0),
//                          child: Row(
//                            children: <Widget>[
//                              Expanded(
//                                child: Text("Answer",
//                                  style: TextStyle(fontSize: 18.0),),
//                                flex: 1,
//                              ),
//                              Expanded(
//                                child: Text("Action",
//                                  style: TextStyle(fontSize: 18.0),),
//                              ),
//                            ],
//                          ),
//                        ),
//                      ],
//                    ),
//                  ),

                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 20.0),
                    child: Column(
                      children: children.map((Survey child){
                        return Row(
                          children: <Widget>[
                            Expanded( child: Text(child.answer,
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

                  isChecked ? Padding(
                    padding: EdgeInsets.all(0.0),
                    child: Row(
                      children: <Widget>[
                    AlertDialog(
                    title: Text('Mutiple Answer',),
                    content: Form(
                      key: _formKey1,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          TextFormField(
                            controller: _freeTextController,
                            decoration: InputDecoration(
                              labelText: 'Answer',
                              //hintText: 'Enter your First Name',
                              //hintStyle: TextStyle(fontSize: 14.0, color: Colors.black54),
                              isDense: true,

                            ),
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
                  )

            ],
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
                              survey.answer = _multipleAnswerController.text;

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