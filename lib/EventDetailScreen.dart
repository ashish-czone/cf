import 'package:flutter/material.dart';

import 'components/MessageTile.dart';

class EventDetailScreen extends StatefulWidget {
  EventDetailScreen({Key key}) : super(key: key);

  @override
  _EventDetailScreenState createState() => _EventDetailScreenState();
}

class _EventDetailScreenState extends State<EventDetailScreen> with TickerProviderStateMixin{

  TabController _tabController;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        title: Text("Event"),
        bottom: TabBar(
          controller: _tabController,
          tabs: [
            Tab(icon: Icon(Icons.directions_car)),
            Tab(icon: Icon(Icons.directions_transit)),
            Tab(icon: Icon(Icons.directions_bike)),
          ],
        ),
      ),
      body: TabBarView(
              controller: _tabController,
              children: [
            ListView.builder(
                itemCount: 8,
                itemBuilder: (BuildContext context, int index){
                  return MessageTile();
                },
            ),
                ListView.builder(
                  itemCount: 5,
                  itemBuilder: (BuildContext context, int index){
                    return MessageTile();
                  },
                ),
                ListView.builder(
                  itemCount: 5,
                  itemBuilder: (BuildContext context, int index){
                    return MessageTile();
                  },
                ),

          ]),



    );
  }
}