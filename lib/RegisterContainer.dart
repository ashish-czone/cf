import 'package:flutter/material.dart';
import 'RegisterScreen.dart';
import 'AddressScreen.dart';
import 'GenderAndBirthScreen.dart';
import 'SpouseAndPartnerScreen.dart';
import 'InviteSpouseAndPartnerScreen.dart';
import 'ChildrenScreen.dart';
import 'models/User.dart';

class _MyInheritedWidget extends InheritedWidget {
     const _MyInheritedWidget({
       Key key,
       @required this.data,
       @required Widget child,
     }) :
//           assert(user != null),
          assert(child != null),
          super(key: key, child: child);

     final MyInheritedWidgetState data;
  

     @override
     bool updateShouldNotify(_MyInheritedWidget old) => true;
}

class MyInheritedWidget extends StatefulWidget {
  MyInheritedWidget({
    Key key,
    this.child,
  }): super(key: key);

  final Widget child;

  @override
  MyInheritedWidgetState createState() => new MyInheritedWidgetState();

  static MyInheritedWidgetState of(BuildContext context){
    return (context.inheritFromWidgetOfExactType(_MyInheritedWidget) as _MyInheritedWidget).data;
  }
}

class MyInheritedWidgetState extends State<MyInheritedWidget>{
  /// List of Items
  User _user = User();
  Child _child = Child();

  /// Getter (number of items)
  User get user => _user;
  Child get child => _child;

  /// Helper method to add an Item
  void updateUser(Map data){
    setState((){
      data.forEach((key, value){

      });
    });
  }

  @override
  Widget build(BuildContext context){
    return new _MyInheritedWidget(
      data: this,
      child: widget.child,
    );
  }
}

class RegisterContainer extends StatefulWidget{

  @override
  _RegisterContainerState createState() => _RegisterContainerState();
}

class _RegisterContainerState extends State<RegisterContainer> {

//  GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  PageController _pageController;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return MyInheritedWidget(

        child: PageView.builder(
          controller: _pageController,
      itemCount: 6,
      itemBuilder: (context, position) {
        switch(position){
          case 1:
            return AddressScreen(pageController: _pageController,);
            break;
          case 2:
            return GenderAndBirthScreen(pageController: _pageController,);
            break;
          case 3:
            return SpouseAndPartnerScreen(pageController: _pageController,);
            break;
          case 4:
            return InviteSpouseAndPartnerScreen(pageController: _pageController,);
            break;
          case 5:
            return ChildrenScreen(pageController: _pageController,);
            break;
          default:
            return RegisterScreen(pageController: _pageController,);
        }
      },
    )
    );
  }
}