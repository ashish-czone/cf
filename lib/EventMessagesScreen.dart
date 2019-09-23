import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'components/MessageTile.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'bloc/AuthBloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:io';
import 'package:date_format/date_format.dart';
import 'package:intl/intl.dart';
import 'models/Event.dart';

class EventMessagesScreen extends StatefulWidget {
  final Event event;
  EventMessagesScreen({this.event, Key key}) : super(key: key);

  @override
  _EventMessagesScreenState createState() => _EventMessagesScreenState();
}

class _EventMessagesScreenState extends State<EventMessagesScreen> {

  TextEditingController _msgController = TextEditingController();
  GlobalKey<FormState> _formKey1 = GlobalKey<FormState>();
  final ScrollController listScrollController = new ScrollController();
  final FocusNode focusNode = new FocusNode();

  String groupChatId;
  File imageFile;
  bool isLoading;
  bool isShowSticker;
  String imageUrl;
  SharedPreferences prefs;
  var listMessage;

  final primaryColor = Color(0x1f182821);

  String peerAvatar = 'https://dummyimage.com/50/ffffff/000000';

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    groupChatId = widget.event.id;
  }

  void sendMessage(String content, int type) {
    // type: 0 = text, 1 = image, 2 = sticker
    if (content.trim() != '') {
      _msgController.clear();

      var documentReference = Firestore.instance
          .collection('messages')
          .document(groupChatId)
          .collection(groupChatId)
          .document(DateTime.now().millisecondsSinceEpoch.toString());

      Firestore.instance.runTransaction((transaction) async {
        await transaction.set(
          documentReference,
          {
            'idFrom': authBloc.user.username,
            'timestamp': DateTime.now().millisecondsSinceEpoch.toString(),
            'content': content,
            'type': type
          },
        );
      });
      //listScrollController.animateTo(0.0, duration: Duration(milliseconds: 300), curve: Curves.easeOut);
    } else {
      Fluttertoast.showToast(msg: 'Nothing to send');
    }
  }

  readLocal() async {
    prefs = await SharedPreferences.getInstance();


    Firestore.instance.collection('users').document(authBloc.user.username).updateData({'chattingWith': groupChatId});

    setState(() {});
  }

  Future getImage() async {
    imageFile = await ImagePicker.pickImage(source: ImageSource.gallery);

    if (imageFile != null) {
      setState(() {
        isLoading = true;
      });
      uploadFile();
    }
  }

  void getSticker() {
    // Hide keyboard when sticker appear
    //focusNode.unfocus();
    setState(() {
      isShowSticker = !isShowSticker;
    });
  }

  Future uploadFile() async {
    String fileName = DateTime.now().millisecondsSinceEpoch.toString();
    StorageReference reference = FirebaseStorage.instance.ref().child(fileName);
    StorageUploadTask uploadTask = reference.putFile(imageFile);
    StorageTaskSnapshot storageTaskSnapshot = await uploadTask.onComplete;
    storageTaskSnapshot.ref.getDownloadURL().then((downloadUrl) {
      imageUrl = downloadUrl;
      setState(() {
        isLoading = false;
        sendMessage(imageUrl, 1);
      });
    }, onError: (err) {
      setState(() {
        isLoading = false;
      });
      Fluttertoast.showToast(msg: 'This file is not an image');
    });
  }

  Widget buildInput() {
    return Container(
      width: double.maxFinite,
      height: 48.0,
      decoration: BoxDecoration(
          border: Border(
              top: BorderSide(color: Colors.grey, width: 0.5)), color: Colors.white),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          Expanded(
            child: Container(
              child: TextField(
                textAlignVertical: TextAlignVertical.center,
                maxLines: 6,
                style: TextStyle(color: Colors.black87, fontSize: 15.0),
                controller: _msgController,
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: 'Type your message...',
                  hintStyle: TextStyle(color: Colors.black54, fontSize: 15.0),
                  prefixIcon: IconButton(
                    icon: Icon(Icons.image),
                    onPressed: getImage,
                    color: Colors.black54,
                  ),
                  suffixIcon: IconButton(
                    icon: Icon(Icons.send),
                    onPressed: () => sendMessage(_msgController.text, 0),
                    color: Colors.black54,
                  ),
                ),
                focusNode: focusNode,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildItem(int index, DocumentSnapshot document) {
    if (document['idFrom'] == authBloc.user.username) {
      // Right (my message)
      return Container(

        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: <Widget>[
            document['type'] == 0
            // Text
                ? Flexible(
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 10.0, vertical: 10.0),
                    decoration: BoxDecoration(
                        color: Colors.blueAccent,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(10.0),
                          bottomLeft: Radius.circular(10.0),
                          bottomRight: Radius.circular(10.0),
                        )),
                    margin: EdgeInsets.only(bottom: 10.0, right: 10.0, left: 10.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: <Widget>[
                        Container(
                          padding: EdgeInsets.only(right: 10.0),
                          child: Text(
                            document['content'],
                            textAlign: TextAlign.right,
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.only(top: 5.0 ,left: 10.0, right: 25.0),
                          child: Text(
                            DateFormat('dd MMM kk:mm')
                                .format(DateTime.fromMillisecondsSinceEpoch(int.parse(document['timestamp']))),
                            style: TextStyle(color: Colors.white70, fontSize: 10.0, fontStyle: FontStyle.italic),
                          ),
                        )
                      ],
                    )
                  ),
                )
                : document['type'] == 1
            // Image
                ? Container(
              child: Material(
                child: CachedNetworkImage(
                  placeholder: (context, url) => Container(
                    child: CircularProgressIndicator(
                    ),
                    width: 200.0,
                    height: 200.0,
                    padding: EdgeInsets.all(70.0),
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: BorderRadius.all(
                        Radius.circular(8.0),
                      ),
                    ),
                  ),
                  errorWidget: (context, url, error) => Material(
                    child: Image.asset(
                      'images/img_not_available.jpeg',
                      width: 200.0,
                      height: 200.0,
                      fit: BoxFit.cover,
                    ),
                    borderRadius: BorderRadius.all(
                      Radius.circular(8.0),
                    ),
                    clipBehavior: Clip.hardEdge,
                  ),
                  imageUrl: document['content'],
                  width: 200.0,
                  height: 200.0,
                  fit: BoxFit.cover,
                ),
                borderRadius: BorderRadius.all(Radius.circular(8.0)),
                clipBehavior: Clip.hardEdge,
              ),
              margin: EdgeInsets.only(bottom: isLastMessageRight(index) ? 20.0 : 10.0, right: 10.0),
            )
            // Sticker
                : Container(
              child: new Image.asset(
                'images/${document['content']}.gif',
                width: 100.0,
                height: 100.0,
                fit: BoxFit.cover,
              ),
              margin: EdgeInsets.only(bottom: isLastMessageRight(index) ? 20.0 : 10.0, right: 10.0),
            ),
          ],
        ),
      );
    } else {
      // Left (peer message)
      return Container(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            isLastMessageLeft(index)
            ? Container(
              child: CachedNetworkImage(
                placeholder: (context, url) => Container(
                  child: CircularProgressIndicator(
                    strokeWidth: 1.0,
                  ),
                  width: 50.0,
                  height: 50.0,
                  padding: EdgeInsets.all(10.0),
                ),
                imageUrl: peerAvatar,
                width: 50.0,
                height: 50.0,
                fit: BoxFit.cover,
              ),
            )
            : Container(width: 50.0),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Container(
                padding: EdgeInsets.only(left: 12.0, top: 8.0, bottom: 2.0),
                child: Text(document["idFrom"],
                  style: TextStyle(
                      fontSize: 12.0,
                      color: Colors.blueGrey
                  ),
                ),
              ),
              document['type'] == 0
              ? Container(
                margin: EdgeInsets.only(left: 10.0),
                padding: EdgeInsets.symmetric(vertical: 10.0),
                decoration: BoxDecoration(
                    color: Colors.blueGrey,
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(10.0),
                      bottomLeft: Radius.circular(10.0),
                      bottomRight: Radius.circular(10.0),
                    )),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Container(
                      padding: EdgeInsets.only(left: 10.0),
                      child: Text(
                        document['content'],
                        textAlign: TextAlign.left,
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                    // Time
                    Container(
                      padding: EdgeInsets.only(top: 5.0 ,left: 25.0, right: 10.0),
                      child: Text(
                        DateFormat('dd MMM kk:mm')
                            .format(DateTime.fromMillisecondsSinceEpoch(int.parse(document['timestamp']))),
                        style: TextStyle(color: Colors.white70, fontSize: 10.0, fontStyle: FontStyle.italic),
                      ),
                    )
                  ],
                )
              )
              : document['type'] == 1
              ? Container(
                margin: EdgeInsets.only(left: 10.0),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10.0)
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10.0),
                      child: CachedNetworkImage(
                        placeholder: (context, url) => Container(
                          child: CircularProgressIndicator(),
                          width: 200.0,
                          height: 200.0,
                          decoration: BoxDecoration(
                            color: Colors.grey,
                          ),
                        ),
                        errorWidget: (context, url, error) => Material(
                          child: Image.asset(
                            'images/img_not_available.jpeg',
                            width: 200.0,
                            height: 200.0,
                            fit: BoxFit.cover,
                          ),
                          borderRadius: BorderRadius.all(
                            Radius.circular(8.0),
                          ),
                          clipBehavior: Clip.hardEdge,
                        ),
                        imageUrl: document['content'],
                        width: 200.0,
                        height: 200.0,
                        fit: BoxFit.cover,
                      ),
                    ),
                    // Time
                    Container(
                      padding: EdgeInsets.only(top: 5.0 ,left: 130.0),
                      child: Text(
                        DateFormat('dd MMM kk:mm')
                            .format(DateTime.fromMillisecondsSinceEpoch(int.parse(document['timestamp']))),
                        style: TextStyle(color: Colors.black87, fontSize: 10.0, fontStyle: FontStyle.italic),
                      ),
                    )
                  ],
                )
              )
              : Container(
                child: Image.asset(
                  'images/${document['content']}.gif',
                  width: 100.0,
                  height: 100.0,
                  fit: BoxFit.cover,
                ),
                margin: EdgeInsets.only(bottom: isLastMessageRight(index) ? 20.0 : 10.0, right: 10.0),
              ),
            ],
          ),
          ],
        ),
      );
    }
  }

  bool isLastMessageLeft(int index) {
    if ((index > 0 && listMessage != null && listMessage[index - 1]['idFrom'] == authBloc.user.username) || index == 0) {
      return true;
    } else {
      return false;
    }
  }

  bool isLastMessageRight(int index) {
    if ((index > 0 && listMessage != null && listMessage[index - 1]['idFrom'] != authBloc.user.username) || index == 0) {
      return true;
    } else {
      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Stack(
      children: <Widget>[
        Column(
          children: <Widget>[
            Expanded(
              child: StreamBuilder(
                stream: Firestore.instance
                    .collection('messages')
                    .document(groupChatId)
                    .collection(groupChatId)
                    .orderBy('timestamp', descending: true)
                    .limit(20)
                    .snapshots(),
                builder: (context, snapshot){
                  if (!snapshot.hasData) {
                    return Center(
                        child: CircularProgressIndicator()
                    );
                  }

                  return ListView.builder(
                    reverse: true,
                      itemCount: snapshot.data.documents.length,
                      itemBuilder: (BuildContext context, int index) {
                        var document = snapshot.data.documents[index];
                        return buildItem(index, document);
                      });
                },
              )
            )
          ],
        ),
        Positioned(
            bottom: 0.0,
            left: 0.0,
            right: 0.0,
            child: Form(
              key: _formKey1,
                child: Row(
                  children: <Widget>[
                  Expanded(child: buildInput()),
                  ],
                )
            )
        )
      ],
    );
  }
}
