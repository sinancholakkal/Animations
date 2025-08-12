import 'package:aminations_sample/home_screen.dart';
import 'package:flutter/material.dart';

class MyHomePage extends StatefulWidget {
   MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  @override
  void initState() {
    splashTime();
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: TweenAnimationBuilder(
          tween: Tween<double>(begin: 0.0,end: 250.0),
          duration: Duration(seconds: 2),
          builder: (context, value, child) {
            return Container(
            width: value,
            height: value,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.deepPurpleAccent,
              boxShadow: [
                BoxShadow(
                  color: Colors.blue.withValues(blue: 0.5),
                  blurRadius: value,
                  spreadRadius: value
                )
              ]
            ),
          );
          },
          
        ),
      ),
    );
  }
  Future<void>splashTime()async{
    await Future.delayed(Duration(seconds: 2));
    Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) {
      return HomeScreen();
    },), (route) {
      return false;
    },);
  }
}