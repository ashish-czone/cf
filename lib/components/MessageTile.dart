import 'package:cf/ThemeColors.dart';
import 'package:flutter/material.dart';
import 'package:cf/EventDetailScreen.dart';

class MessageTile extends StatelessWidget{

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
                    Row(
                      children: <Widget>[
                        Padding(child: Text('SYSTEM'), padding: EdgeInsets.only(bottom: 10.0),),
                        Text('1 day')
                      ],
                    ),
                    Text('Survey – Are you interested in participating In a book discussion group?', style: TextStyle(
                        color: ThemeColors.grey,
                        fontStyle: FontStyle.italic
                    ),),
                    Text('Would you like to join in some Kids Play Time gatherings?')
                  ],
                )
            ),

          ],
        ),
      ),
      onTap: (){
        Navigator.push(context, MaterialPageRoute(builder: (context) => EventDetailScreen()));
      },
    );
  }
}