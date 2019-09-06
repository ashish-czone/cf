import 'package:flutter/material.dart';
import 'MessagesScreen.dart';
import 'EventsScreen.dart';
import 'NewEventScreen.dart';
import 'CreateSurveyScreen.dart';
import 'FindPeopleScreen.dart';
import 'GroupScreen.dart';

class TabControllerWidget extends StatefulWidget {
  TabControllerWidget({Key key}) : super(key: key);

  @override
  _TabControllerWidgetState createState() => _TabControllerWidgetState();
}

class _TabControllerWidgetState extends State<TabControllerWidget> {
  int _selectedIndex = 0;
  static const TextStyle optionStyle =
  TextStyle(fontSize: 30, fontWeight: FontWeight.bold);
  static List<Widget> _widgetOptions = <Widget>[
    MessagesScreen(),
    EventsScreen(),
    Text(
      '',
      style: optionStyle,
    ),
    GroupScreen(),
    FindPeopleScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Messages"),
        automaticallyImplyLeading: false,
        actions: <Widget>[
          FlatButton(
            textColor: Colors.white,
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => CreateSurveyScreen()));
            },
            child: Text("Create Survey", style: TextStyle(fontSize: 15.0),),
            shape: CircleBorder(side: BorderSide(color: Colors.transparent)),
          ),
        ],

      ),
      body: Center(
        child: _widgetOptions.elementAt(_selectedIndex),
      ),
      bottomNavigationBar: BottomAppBar(
        shape: CircularNotchedRectangle(),
        color: Colors.red,
        notchMargin: 5,
        clipBehavior: Clip.antiAlias,
        child: BottomNavigationBar(
          showUnselectedLabels: true,
            type: BottomNavigationBarType.fixed,
            unselectedItemColor: Colors.black54,
            items: const <BottomNavigationBarItem>[
              BottomNavigationBarItem(
                icon: Icon(Icons.message),
                title: Text('Messages'),
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.calendar_today),
                title: Text('Events'),
              ),
              BottomNavigationBarItem(title: Text(""), icon: Icon(Icons.school, color: Colors.transparent,)),
              BottomNavigationBarItem(
                icon: Icon(Icons.school),
                title: Text('Groups'),
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.school),
                title: Text('Find People'),
              ),
            ],
            currentIndex: _selectedIndex,
            selectedItemColor: Colors.amber[800],
            onTap: _onItemTapped,
          ),
        ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
          onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => NewEventScreen()))
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }
}