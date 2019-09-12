import 'package:flutter/material.dart';
import 'GenderAndBirthScreen.dart';
import 'RegisterContainer.dart';

class AddressScreen extends StatefulWidget {

  final PageController pageController;

  AddressScreen({@required this.pageController});

  @override
  _AddressScreenState createState() => _AddressScreenState();

}

class _AddressScreenState extends State<AddressScreen> {

  TextEditingController _addressController = TextEditingController();
  TextEditingController _cityController = TextEditingController();
  TextEditingController _stateController = TextEditingController();
  TextEditingController _zipController = TextEditingController();
  TextEditingController _neighborhoodController = TextEditingController();
  TextEditingController _approximateAddressController = TextEditingController();

  GlobalKey<FormState> _formKey3 = GlobalKey<FormState>();

  bool _obscureText = true;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
//    User user = MyInheritedWidget.of(context).user;
//    _phoneController.text = user.phone;
  }

  void _toggle() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        title: Text("Your home address"),
      ),
      body: SingleChildScrollView(
        child: Form(
          key: _formKey3,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Container(
                padding: EdgeInsets.symmetric(horizontal: 20.0),
                child: TextFormField(
                  controller: _addressController,
                  style: TextStyle(fontSize: 20.0, color: Colors.black, fontWeight: FontWeight.w500),
                  validator: (value){
                    if (value.isEmpty) {
                      return 'Please Enter Address';
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    labelText: 'Address',
                    labelStyle: TextStyle(fontSize: 20.0, color: Colors.black54, fontWeight: FontWeight.w700),
                    //hintText: 'Enter your First Name',
                    //hintStyle: TextStyle(fontSize: 14.0, color: Colors.black54),
                    isDense: true,

                  ),
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    Padding(
                      padding: EdgeInsets.all(0.0),
                      child: Row(
                        children: <Widget>[
                          Expanded(
                            child: Container(
                              margin: EdgeInsets.only(right: 5.0),
                              child: TextFormField(
                                controller: _cityController,
                                style: TextStyle(fontSize: 20.0, color: Colors.black, fontWeight: FontWeight.w500),
                                validator: (value){
                                  if (value.isEmpty) {
                                    return 'Please Enter City';
                                  }
                                  return null;
                                },
                                decoration: InputDecoration(
                                  labelText: 'City',
                                  labelStyle: TextStyle(fontSize: 20.0, color: Colors.black54, fontWeight: FontWeight.w700),

                                  //hintText: 'Enter your First Name',
                                  //hintStyle: TextStyle(fontSize: 14.0, color: Colors.black54),
                                  isDense: true,

                                ),
                              ),
                            ),
                            flex: 2,
                          ),
                          Expanded(
                            child: Container(
                              margin: EdgeInsets.only(right: 5.0),
                              child: TextFormField(
                                controller: _stateController,
                                style: TextStyle(fontSize: 20.0, color: Colors.black, fontWeight: FontWeight.w500),
                                validator: (value){
                                  if (value.isEmpty) {
                                    return 'Please Enter State';
                                  }
                                  return null;
                                },
                                decoration: InputDecoration(
                                  labelText: 'State',
                                  labelStyle: TextStyle(fontSize: 20.0, color: Colors.black54, fontWeight: FontWeight.w700),
                                  //hintText: 'Enter your First Name',
                                  //hintStyle: TextStyle(fontSize: 14.0, color: Colors.black54),
                                  isDense: true,

                                ),
                              ),
                            ),
                            flex: 1,
                          ),
                          Expanded(
                            child: TextFormField(
                              controller: _zipController,
                              style: TextStyle(fontSize: 20.0, color: Colors.black, fontWeight: FontWeight.w500),
                              validator: (value){
                                if (value.isEmpty) {
                                  return 'Please Enter Zip';
                                }
                                return null;
                              },
                              decoration: InputDecoration(
                                labelText: 'Zip',
                                labelStyle: TextStyle(fontSize: 20.0, color: Colors.black54, fontWeight: FontWeight.w700),
                                //hintText: 'Enter your First Name',
                                //hintStyle: TextStyle(fontSize: 14.0, color: Colors.black54),
                                isDense: true,

                              ),
                            ),
                            flex: 1,
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 20.0),
                child: TextFormField(
                  controller: _neighborhoodController,
                  style: TextStyle(fontSize: 20.0, color: Colors.black, fontWeight: FontWeight.w500),
                  validator: (value){
                    if (value.isEmpty) {
                      return 'Please Enter Neighborhood';
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    labelText: 'Neighborhood',
                    labelStyle: TextStyle(fontSize: 20.0, color: Colors.black54, fontWeight: FontWeight.w700),
                    //hintText: 'Enter your First Name',
                    //hintStyle: TextStyle(fontSize: 14.0, color: Colors.black54),
                    isDense: true,

                  ),
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 20.0),
                child: TextFormField(
                  controller: _approximateAddressController,
                  style: TextStyle(fontSize: 20.0, color: Colors.black, fontWeight: FontWeight.w500),
                  validator: (value){
                    if (value.isEmpty) {
                      return 'Please Enter Approximate Address';
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    labelText: 'Approximate Address',
                    labelStyle: TextStyle(fontSize: 20.0, color: Colors.black54, fontWeight: FontWeight.w700),
                    //hintText: 'Enter your First Name',
                    //hintStyle: TextStyle(fontSize: 14.0, color: Colors.black54),
                    isDense: true,

                  ),
                ),
              ),
              Container(
                margin: EdgeInsets.only(bottom: 30.0 ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                      Padding(
                        padding: const EdgeInsets.only(top:50.0, right: 15.0),
                        child: Row(
                          children: <Widget>[
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 20.0),
                              child: Icon(Icons.wb_incandescent, size: 24.0,),
                            ),
                            Expanded(
                              child: Text(
                                "We need your address, of course, because verything is based on connecting with people near you. However, your exact address will not be seen by others (unless you host an event), but instead we’ll use the approximate address.",
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(fontSize: 14.0, height: 1.6),
                                maxLines: 5,
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
              Container(
                alignment: Alignment.centerRight,
                margin: EdgeInsets.only(right: 20.0, bottom: 30.0),
                child: RaisedButton(
                  onPressed: () {
                    if(_formKey3.currentState.validate()){
                      final MyInheritedWidgetState state = MyInheritedWidget.of(context);
                      state.user.address = _addressController.text;
                      state.user.city = _cityController.text;
                      state.user.state = _stateController.text;
                      state.user.zip = _zipController.text;
                      state.user.neighborhood = _neighborhoodController.text;
                      state.user.approximateAddress = _approximateAddressController.text;

                      //Navigator.push(context, MaterialPageRoute(builder: (context) => GenderAndBirthScreen()));
                      widget.pageController.animateToPage(2, duration: const Duration(milliseconds: 400),
                        curve: Curves.easeInOut);
                    }
                  },
                  elevation: 8.0,
                  textColor: Colors.white,
                  padding: EdgeInsets.zero,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25.0)),
                  child: Container(
                    width: 100.0,
                    padding: EdgeInsets.symmetric(vertical: 10.0),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                        // Add one stop for each color. Stops should increase from 0 to 1
                        stops: [0.1, 0.7],
                        colors: [
                          // Colors are easy thanks to Flutter's Colors class.
                          Colors.grey,
                          Colors.grey,
                        ],
                      ),
                      borderRadius: BorderRadius.circular(25.0),
                    ),
                    child: Center(
                      child: Text("Next",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                        ),
                      ),
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

}