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
              title: Text(widget.survey.question,
                textAlign: TextAlign.center,
                style: TextStyle(
                    color: Colors.black87,
                    fontSize: 16.0
                ),
              ),
              content: Form(
                key: _formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    widget.survey.questionType == 'Free Text'
                        ? TextFormField(
                          controller: _freeTextController,
                          validator: (value) {
                            if (value.isEmpty) {
                              return 'Please Enter Text';
                            }
                            return null;
                          },
                          decoration: InputDecoration(
                            labelText: 'Answer',
                            labelStyle: TextStyle(color: Colors.black54),
                            isDense: true,

                          ),
                        )
                        : Container(),
                    widget.survey.questionType == 'Single Selection'
                        ? Container(
                        padding: EdgeInsets.symmetric(horizontal: 0.0),
                        child: Column(
                          children: widget.survey.choices.map((Choice choice){
                            return Container(
                              padding: EdgeInsets.symmetric(horizontal: 10.0),
                              child: Row(
                                children: <Widget>[
                                  Expanded(
                                    child: Container(
                                      child: Text(
                                        choice.text,
                                        style: TextStyle(
                                          fontSize: 16.0,
                                        ),
                                      ),
                                    ),
                                  ),
                                  Container(
                                    child: Radio(
                                      activeColor: Colors.black54,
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
                              ),
                            );
                          }).toList(),
                        ))
                        : Container(),
                    widget.survey.questionType == 'Multiple Selection'
                        ? Container(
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
//                                Container(
//                                    child: Wrap(
//                                      spacing: 10.0,
//                                      children: List<Widget>.generate(Neighborhood.values.length,(int index) {
//                                        return ChoiceChip(
//                                          label: Text(enumToString(Neighborhood.values[index])),
//                                          selected: event.neighborhoods.indexOf(Neighborhood.values[index]) != -1,
//                                          onSelected: (bool value) {
//                                            setState(() {
//                                              if(value){
//                                                event.neighborhoods.add(Neighborhood.values[index]);
//                                              }else{
//                                                event.neighborhoods.remove(Neighborhood.values[index]);
//                                              }
//                                            });
//                                          },
//                                        );
//                                      },
//                                      ).toList(),
//                                    )
//                                ),
                              ],
                            );
                          }).toList(),

                        ))
                        : Container(),
                    Container(
                      margin: EdgeInsets.only(top: 20.0),
                      alignment: Alignment.center,
                      child: MaterialButton(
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
                        color: Colors.blueGrey,
                        child: Text('Submit',
                          style: TextStyle(fontSize: 18.0, color: Colors.white,),),
                      ),
                    ),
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
        margin: EdgeInsets.all(5.0),
        //box-shadow: 0 10px 15px -3px rgba(0, 0, 0, 0.1), 0 4px 6px -2px rgba(0, 0, 0, 0.05);
        decoration: BoxDecoration(
          color: Colors.white70,
          borderRadius: BorderRadius.circular(10.0),
          boxShadow: [
            BoxShadow(
              color: Color(0x1a000000),
              offset: Offset(0.0, 10.0),
              blurRadius: 15.0,
              spreadRadius: -3.0
            ),
            BoxShadow(
                color: Color(0x0d000000),
                offset: Offset(0.0, 4.0),
                blurRadius: 6.0,
                spreadRadius: -2.0
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Container(
              width: 100,
              height: 100,
              padding: EdgeInsets.all(10.0),
              child: ClipRRect(
              borderRadius: BorderRadius.circular(10.0),
                child: Image(
                  image: NetworkImage('https://flutter.github.io/assets-for-api-docs/assets/widgets/owl.jpg'),
                ),
              )
            ),

            Expanded(
                child: Container(
                  padding: EdgeInsets.only(top: 10.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Container(
                        margin: EdgeInsets.only(bottom: 10.0, right: 10.0),
                        child: Text(widget.survey.question,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                              color: Colors.black87,
                              fontSize: 16.0
                          ),
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(vertical:5.0, horizontal: 10.0),
                        decoration: BoxDecoration(
                          color: Colors.grey,
                          borderRadius: BorderRadius.circular(25.0)
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            Icon(Icons.calendar_today, size: 14.0,color: Colors.white,),
                            Padding(padding: EdgeInsets.only(left: 5.0),),
                            Text("1 day ago", style: TextStyle(fontSize: 12.0, color: Colors.white),)
                          ],
                        ),
                      )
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



