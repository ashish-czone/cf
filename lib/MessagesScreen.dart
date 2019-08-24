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
    return Scaffold(
      body: CustomScrollView(
        slivers: <Widget>[
          SliverToBoxAdapter(
            child: Container(
              color: Colors.blueGrey[200],
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: <Widget>[
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("ALL", style: TextStyle(
                        fontSize: 16.0,
                        fontWeight: FontWeight.bold
                    ),),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("UNREAD", style: TextStyle(
                        fontSize: 16.0,
                        color: Colors.white
                    )),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("DIRECT", style: TextStyle(
                        fontSize: 16.0,
                        color: Colors.white
                    )),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("GROUP", style: TextStyle(
                        fontSize: 16.0,
                        color: Colors.white
                    )),
                  )
                ],
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
                    (BuildContext context, int index) {
                  return MessageTile();
                },
                childCount: 3
            ),

          ),
          SliverToBoxAdapter(
            child: Divider(),
          ),
          SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text("ALL MESSAGES", style: TextStyle(
                    fontSize: 18.0
                ),),
              )
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
                    (BuildContext context, int index) {
                  return MessageTile();
                }
            ),
          ),
        ],
      )
    );
    }

}

