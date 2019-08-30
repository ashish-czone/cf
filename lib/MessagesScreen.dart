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

          FutureBuilder<DataList<Survey>>(
            future: surveyBloc.getSurveys(),
              builder: (BuildContext context,
              AsyncSnapshot<DataList<Survey>> snapshot) {
              switch (snapshot.connectionState) {
                case ConnectionState.none:
                  return SliverToBoxAdapter(child: Text('Input a URL to start'));
                case ConnectionState.waiting:
                  return SliverToBoxAdapter(child: Center(child: new CircularProgressIndicator()));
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
//                  ListView.builder(
//                      itemCount: snapshot.data.data.length,
//                      itemBuilder: (BuildContext context, int index) {
//                        return EventTile(
//                          event: snapshot.data.data[index],
//                        );
//                      });

                    }else{
                      return SliverToBoxAdapter(child: Text("No Events found!"));
                    }
                }
              }
              return Container();
          }),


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
//                  return MessageTile();
                }
            ),
          ),
        ],
      )
    );
    }

}

