import 'package:flutter/material.dart';
import 'components/MessageTile.dart';

class MessagesScreen extends StatefulWidget {
  MessagesScreen({Key key}) : super(key: key);

  @override
  _MessagesScreenState createState() => _MessagesScreenState();
}

class _MessagesScreenState extends State<MessagesScreen> {
  
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return CustomScrollView(
      slivers: <Widget>[
        SliverToBoxAdapter(
          child: Row(
            children: <Widget>[
              Text("ALL"),
              Text("UNREAD"),
              Text("DIRECT"),
              Text("GROUP"),
            ],
          ),
        ),
        SliverList(
            delegate: SliverChildBuilderDelegate(
              (BuildContext context, int index){
                return MessageTile();
              },
              childCount: 3
            ),

        ),
      SliverToBoxAdapter(
        child:Text("ALL MESSAGES", style: TextStyle(
          fontSize: 22.0
        ),)
    ),
        SliverList(
          delegate: SliverChildBuilderDelegate(
                  (BuildContext context, int index){
                return MessageTile();
              }
          ),
        ),
      ],
    );
  }
}

