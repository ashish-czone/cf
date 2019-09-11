import 'package:cf/ThemeColors.dart';
import 'package:flutter/material.dart';
import 'package:cf/EventScreen.dart';
import 'package:cf/models/Survey.dart';
import 'package:cf/bloc/SurveyBloc.dart';
import 'package:fluttertoast/fluttertoast.dart';

enum Status {
  PENDING,
  SUCCESS,
  ERROR
}

class MessageTile extends StatefulWidget{

  final Survey survey;

  MessageTile(this.survey);

  @override
  _MessageTileState createState() => _MessageTileState();
}

class _MessageTileState extends State<MessageTile> {
  final _formKey = GlobalKey<FormState>();

  Status status;

  TextEditingController _freeTextController = TextEditingController();

  List<Choice> choice = List();

  Attempt attempt = Attempt();

  String radioSelection;


  List<String> checkboxSelections = List();

  Future<String> _asyncInputDialog(BuildContext context) async {

    return showDialog<String>(
      context: context,
      barrierDismissible: true, // dialog is dismissible with a tap on the barrier
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setDialogState){
            return AlertDialog(
              title: Text("Survey"),
              content: Form(
                key: _formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    widget.survey.questionType == 'Free Text' ? TextFormField(
                      controller: _freeTextController,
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
                    ) : Container(),

                    widget.survey.questionType == 'Single Selection' ? Container(
                        padding: EdgeInsets.symmetric(horizontal: 0.0),
                        child: Column(
                          children: widget.survey.choices.map((Choice choice){
                            return Row(
                              children: <Widget>[
                                Expanded(
                                  child: Container(
                                    padding: EdgeInsets.only(left: 10.0),
                                    child: Text(
                                      choice.text,
                                      style: TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ),
                                ),
                                Container(
                                  padding: EdgeInsets.only(right: 10.0),
                                  child: Radio(
                                    value: choice.text,
                                    groupValue: radioSelection,
                                    onChanged: (String value){
                                      setDialogState((){
                                        radioSelection = value;
                                      });
                                    },
                                  ),
                                )
                              ],
                            );
                          }).toList(),
                        )) : Container(),

                    widget.survey.questionType == 'Multiple Selection' ?
                    Container(
                        padding: EdgeInsets.symmetric(horizontal: 0.0),
                        child: Column(
                          children: widget.survey.choices.map((Choice choice){
                            return Row(
                              children: <Widget>[
                                Expanded(
                                  child: Container(
                                    padding: EdgeInsets.only(left: 10.0),
                                    child: Text(
                                      choice.text,
                                      style: TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ),
                                ),
                                Container(
                                  padding: EdgeInsets.only(right: 10.0),
                                  child: Checkbox(
                                    value: checkboxSelections.indexOf(choice.text) != -1,
                                    onChanged: (value){
                                      if(value){
                                        setDialogState((){
                                          checkboxSelections.add(choice.text);
                                        });
                                      }else{
                                        setDialogState((){
                                          checkboxSelections.remove(choice.text);
                                        });
                                      }
                                    },
                                  ),
                                ),
                              ],
                            );
                          }).toList(),
                        ))
                        : Container(),

                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: RaisedButton(
                        child: Text("Submit"),
                        onPressed: () async{
                          if (_formKey.currentState.validate()) {
                            this.setState((){
                              status = Status.PENDING;
                            });
                            if(widget.survey.questionType == 'Free Text'){
                              Map<String, dynamic> response = await surveyBloc.surveyFreeTextAnswer(_freeTextController.text, widget.survey.id);
                              if(response["error"] != null){
                                this.setState((){
                                  status = Status.ERROR;
                                });
                              } else {
                                Fluttertoast.showToast(msg: "Survey Submit Successful");
                              }
                            } else if(widget.survey.questionType == "Single Selection"){
                              Map<String, dynamic> response = await surveyBloc.surveySingleAnswer(radioSelection, widget.survey.id);
                              if(response["error"] != null){
                                this.setState((){
                                  status = Status.ERROR;
                                });
                              } else {
                                Fluttertoast.showToast(msg: "Survey Submit Successful");
                              }
                            } else if(widget.survey.questionType == 'Multiple Selection'){
                              Map<String, dynamic> response = await surveyBloc.surveyMultipleAnswer(checkboxSelections, widget.survey.id);
                              if(response["error"] != null){
                                this.setState((){
                                  status = Status.ERROR;
                                });
                              } else {
                                Fluttertoast.showToast(msg: "Survey Submit Successful");
                              }
                            } else {
                              return null;
                            }
                            _formKey.currentState.reset();
                            Navigator.of(context).pop();
                          }
                        },
                      ),
                    )
                  ],
                ),
              ),
            );
          }
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return GestureDetector(
      onTap: (){
        _asyncInputDialog(context);
      },
      child: Container(
        padding: EdgeInsets.all(10.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            Container(
              width: 75,
              height: 75,
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  image: DecorationImage(image: NetworkImage("https://dummyimage.com/50/ffffff/000000"))
              ),
            ),
            Expanded(
                child: Container(
                  padding: EdgeInsets.only(left: 10.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Container(
                        child: Text('1 day',
                          style: TextStyle(
                              fontSize: 12.0
                          ),
                        ),
                      ),
                      Padding(padding: EdgeInsets.symmetric(vertical: 8.0),),
                      Container(
                        child: Text('Survey – ${widget.survey.question}?',
                          style: TextStyle(
                              color: Colors.blueGrey[500],
                              fontStyle: FontStyle.italic
                          ),
                        ),
                      ),
                    ],
                  ),
                )
            ),
          ],
        ),
      ),
    );
  }
}



