import 'package:flutter/material.dart';
import 'components/EventBlock.dart';
import 'models/Event.dart';

class EventDetailScreen extends StatefulWidget {

  final Event event;

  EventDetailScreen({this.event, Key key}) : super(key: key);

  @override
  _EventDetailScreenState createState() => _EventDetailScreenState();
}

class _EventDetailScreenState extends State<EventDetailScreen>
    with TickerProviderStateMixin {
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
    return EventBlock(event: widget.event);
  }
}
