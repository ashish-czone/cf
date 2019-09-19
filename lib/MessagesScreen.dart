import 'package:cf/resources/ApiProvider.dart';
import 'package:flutter/material.dart';
import 'components/MessageTile.dart';
import 'package:cf/models/Survey.dart';
import 'package:cf/bloc/SurveyBloc.dart';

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
              padding: EdgeInsets.all(8.0),
              child: Row(
                children: <Widget>[
                  Container(
                    padding: EdgeInsets.all(8.0),
                    child: Text("ALL", style: TextStyle(
                        fontSize: 16.0,
                        fontWeight: FontWeight.bold
                    ),),
                  ),
                  Container(
                    padding: EdgeInsets.all(8.0),
                    child: Text("UNREAD", style: TextStyle(
                        fontSize: 16.0,
                        color: Colors.white
                    )),
                  ),
                  Container(
                    padding: EdgeInsets.all(8.0),
                    child: Text("DIRECT", style: TextStyle(
                        fontSize: 16.0,
                        color: Colors.white
                    )),
                  ),
                  Container(
                    padding: EdgeInsets.all(8.0),
                    child: Text("GROUP", style: TextStyle(
                        fontSize: 16.0,
                        color: Colors.white
                    )),
                  )
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
              child: Container(
                padding: EdgeInsets.all(16.0),
                child: Text("ALL SURVEYS", style: TextStyle(
                    fontSize: 18.0
                ),),
              )
          ),
          FutureBuilder<DataList<Survey>>(
            future: surveyBloc.getSurveys(),
              builder: (BuildContext context,
              AsyncSnapshot<DataList<Survey>> snapshot) {
              switch (snapshot.connectionState) {
                case ConnectionState.none:
                  return SliverToBoxAdapter(child: Text('Input a URL to start'));
                case ConnectionState.waiting:
                  return SliverToBoxAdapter(
                      child: Container(
                        padding: EdgeInsets.symmetric(vertical: 10.0),
                          child: Center(
                            child: CircularProgressIndicator(),)));
                case ConnectionState.active:
                  return SliverToBoxAdapter(child: Text(''));
                case ConnectionState.done:
                if (snapshot.hasError) {
                return SliverToBoxAdapter(
                  child: Text(
                  '${snapshot.error}',
                  style: TextStyle(color: Colors.red),
                  ),
                );
                } else {
                if(snapshot.hasData){
                  return SliverList(
                    delegate: SliverChildBuilderDelegate(
                            (BuildContext context, int index) {
                          return MessageTile(
                              snapshot.data.data[index]
                          );
                        },
                        childCount: snapshot.data.data.length
                    ),
                  );
                    }else{
                      return SliverToBoxAdapter(
                          child: Text("No Events found!"));
                    }
                }
              }
              return Container();
          }),
          SliverToBoxAdapter(
            child: Divider(),
          ),
          SliverToBoxAdapter(
              child: Container(
                padding: EdgeInsets.all(16.0),
                child: Text("ALL MESSAGES", style: TextStyle(
                    fontSize: 18.0
                ),),
              )
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
                    (BuildContext context, int index) {
//                  return MessageTile();
                }
            ),
          ),
        ],
      )
    );
    }

}

