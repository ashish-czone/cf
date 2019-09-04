import 'package:cf/ThemeColors.dart';
import 'package:flutter/material.dart';
import 'package:cf/EventScreen.dart';
import 'package:cf/models/Survey.dart';

class MessageTile extends StatelessWidget{

  final Survey survey;

  MessageTile(this.survey);

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return GestureDetector(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 25.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Expanded(
              flex: 1,
              child: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    image: DecorationImage(image: NetworkImage("https://dummyimage.com/50/ffffff/000000"))
                ),
              ),
            ),
            Expanded(
                flex: 4,
                child: Column(
                  children: <Widget>[
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8.0),
                      child: Row(
                        children: <Widget>[
                          Text(survey.question),

//                          Padding(
//                            padding: const EdgeInsets.only(left: 8.0),
//                            child: Text('1 day', style: TextStyle(
//                              fontSize: 12.0
//                            ),),
//                          )
                        ],
                      ),
                    ),
                    Column(
                      children: survey.choices.map((Choice choice){
                        return Row(
                          children: <Widget>[
                            Expanded( child: Text(choice.name,
                              style: TextStyle(fontSize: 15.0),
                            ), flex: 1,),
                          ],
                        );
                      }).toList(),
                    ),
//                    Padding(
//                      padding: const EdgeInsets.only(bottom: 4.0),
//                      child: Text('Survey – Are you interested in participating In a book discussion group?', style: TextStyle(
//                          color: Colors.blueGrey[500],
//                          fontStyle: FontStyle.italic
//                      ),),
//                    ),
//                    Text('Would you like to join in some Kids Play Time gatherings?')
                  ],
                )
            ),

          ],
        ),
      ),
      onTap: (){
//        Navigator.push(context, MaterialPageRoute(builder: (context) => EventScreen()));
      },
    );
  }
}