import 'dart:async';

import 'package:chatbot_app/screens/dashboard_screen.dart';
import 'package:chatbot_app/utils/util_helper.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  bool isVisible = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Timer(Duration(milliseconds: 600), (){
      isVisible = true;
      setState(() {});
    });

    Timer(Duration(seconds: 2), (){
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => DashboardScreen()));   
       });


  }


  @override
  Widget build(BuildContext context) {
    final mqData = MediaQuery.of(context);

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/icon/robot.png',
              height: mqData.size.width * 0.3,
              width: mqData.size.width * 0.3,
              fit: BoxFit.cover,
            ),
            SizedBox(height: mqData.size.height * 0.02),
            AnimatedOpacity(
              duration: Duration(seconds: 1),
               opacity: isVisible ? 1.0 : 0.0,
              child: Text('Chat Bot', style: mTextStyle18(
                fontColor: Colors.orange,
                fontWeight: FontWeight.bold
              )),
            )
          ],
        ),
      ),
    );
  }
}
