import 'package:flutter/material.dart';

import 'EventParticipantsScreen.dart';
import 'EventMessagesScreen.dart';
import 'EventDetailScreen.dart';
import 'models/Event.dart';

class EventScreen extends StatefulWidget {

  final Event event;

  EventScreen({this.event});

  @override
  _EventScreenState createState() => _EventScreenState();
}

class _EventScreenState extends State<EventScreen> with TickerProviderStateMixin{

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
        title: Text(
          widget.event.name,
          overflow: TextOverflow.ellipsis,
          maxLines: 1,
        ),
        bottom: TabBar(
          controller: _tabController,
          tabs: [
            Tab(icon: Icon(Icons.message)),
            Tab(icon: Icon(Icons.event_note)),
            Tab(icon: Icon(Icons.group)),
          ],
        ),
      ),
      body: TabBarView(
          controller: _tabController,
          children: [
            EventMessagesScreen(event: widget.event,),
            EventDetailScreen(event: widget.event),
            EventParticipantsScreen(event: widget.event)

          ]),

    );
  }
}