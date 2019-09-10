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


//  Future<String> _asyncInputDialog(BuildContext context) async {
//
//    return showDialog<String>(
//      context: context,
//      barrierDismissible: true, // dialog is dismissible with a tap on the barrier
//      builder: (BuildContext context) {
//        return AlertDialog(
//          title: Text(dropdownValues),
//          content: Form(
//            key: _formKey2,
//            child: Column(
//              mainAxisSize: MainAxisSize.min,
//              children: <Widget>[
//                TextFormField(
//                  controller: _multipleAnswerController,
//                  validator: (value) {
//                    if (value.isEmpty) {
//                      return 'Please answer';
//                    }
//                    return null;
//                  },
//                  decoration: InputDecoration(
//                    labelText: 'Answer',
//                    isDense: true,
//
//                  ),
//                ),
//                Padding(
//                  padding: const EdgeInsets.all(8.0),
//                  child: RaisedButton(
//                    child: Text("Submit"),
//                    onPressed: () {
//                      if (_formKey2.currentState.validate()) {
//                        addChild();
//                        _formKey2.currentState.reset();
//                        Navigator.of(context).pop();
//                      }
//                    },
//                  ),
//                )
//              ],
//            ),
//          ),
//
//        );
//      },
//    );
//  }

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
                    padding: EdgeInsets.all(0.0),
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
                                return 'Please Enter Question';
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
                    padding: const EdgeInsets.symmetric(horizontal: 0.0),
                    child: Row(
                      children: <Widget>[
                        Expanded(child: Text("Answer Type: "), flex: 4,),
                        Expanded(child: DropdownButton<String>(
                            value: dropdownValues,
                            onChanged: (String newValue) {
                              setState(() {
                                dropdownValues = newValue;
                              });
                            },
                            items: <String>['Select', 'Free Text', 'Single Selection','Multiple Selection']
                                .map<DropdownMenuItem<String>>((String value) {
                              return DropdownMenuItem<String>(
                                value: value,
                                child: Text(value)
                              );
                            })
                                .toList(),
                          ),
                          flex: 6,
                        ),
                      ],
                    ),
                  ),

                  (dropdownValues == 'Single Selection' || dropdownValues == 'Multiple Selection') ?
                  Column(
                    children: [
                      Column(
                      children: <Widget>[
                        Padding(
                          padding: EdgeInsets.all(0.0),
                          child: Row(
                            children: <Widget>[
                              Expanded(
                                child: Text("Choice:",
                                  style: TextStyle(fontSize: 15.0),),
                                flex: 1,
                              ),
                              Expanded(
                                child: RaisedButton(
                                  onPressed: (){
                                    addChild();
                                  },
                                  child: Text(
                                      'Add +',
                                      style: TextStyle(fontSize: 20)
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    )
      ],
                  )
                  : Container(),



                  (dropdownValues == 'Single Selection' || dropdownValues == 'Multiple Selection') ? Container(
                    child: Column(
                      children: choices.map((Choice choice){
                        int index = choices.indexOf(choice);
                        return Row(
                          children: <Widget>[
                            Expanded( child: TextFormField(
                              controller: _multipleAndSingleAnswerControllers[index],
                              validator: (value) {
                                if (value.isEmpty) {
                                  return 'Please Enter Text';
                                }
                                return null;
                              },
                              decoration: InputDecoration(
                                labelText: 'Answer',
                                isDense: true,
                              ),
                            ), flex: 1,),
                            GestureDetector(onTap: (){
                              removeChild(choice);
                            }, child: Icon(Icons.remove_circle_outline),),
                          ],
                        );
                      }).toList(),
                    ),
                  ): Container(),


                  Container(
                      child: Center(
                        child: RaisedButton(
                            child: status == Status.PENDING?
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: <Widget>[
                                Text("Submit"),
                                SizedBox(
                                  child: CircularProgressIndicator(
                                    backgroundColor: Colors.white,
                                  ),
                                  height: 20.0,
                                  width: 20.0,
                                ),
                              ],
                            ): Container(
                              child: Text("Submit"),
                            ),
                          onPressed: status == Status.PENDING? null: () async {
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