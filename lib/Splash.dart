
import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:userapp/LoginScreen.dart';
import 'package:userapp/video_call_screen.dart';

import 'WebRTCChatScreen.dart';

class Splash extends StatefulWidget{

  _Splash createState() =>  _Splash();
}


class _Splash extends State<Splash> {


  @override
  void initState() {
    GoTO();
 }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // change if needed
      body: Center(
        child: Image.asset(
          'assets/images/logo.png',
          width: 300, // adjust size
          height: 300,
        ),
      ),
    );
  }

  void GoTO() async {
      Timer(Duration(seconds: 5), () => Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (context) =>  WebRTCChatScreen())));

  }
}