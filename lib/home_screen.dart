import 'dart:math';

import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  late AnimationController animatorController;
  late Animation<double> logoFadeAnimation;
  late Animation<Offset> sliderController;
  late Animation<Alignment> elButton;
  late AnimationController elAnimationController;
  bool isMoved = false;
  double bx = 0;
  double by = 0;
  double ex = 0;
  double ey = 0;

  @override
  void initState() {
    animatorController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 1900),
    );
    logoFadeAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(animatorController);
    sliderController = Tween(
      begin: Offset(-1, -0.75),
      end: Offset(0, 0),
    ).animate(animatorController);
    animatorController.forward();
    elAnimationController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 10)
    );
    elButton = Tween(
      begin: Alignment(bx, by),
      end: Alignment(ex, ey),
    ).animate(elAnimationController);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(100),
          child: SlideTransition(
            position: sliderController,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FadeTransition(
                  opacity: logoFadeAnimation,
                  child: Icon(Icons.ac_unit_sharp, size: 100),
                ),
                TextField(decoration: InputDecoration(label: Text("Username"))),
                TextField(
                  decoration: InputDecoration(label: Text("Password ")),
                ),
                AlignTransition(
                  
                  alignment: elButton,
                  child: ElevatedButton(
                    onPressed: () {
                      if (isMoved) {
                        
                        ex =0;
                        ey = 0;
                      } else {
                        
                          ex = 1;
                          ey = 1;
                        
                      }
                      setState(() {
                        isMoved = !isMoved;
                        elButton = Tween(
                          begin: elButton.value,
                          end: Alignment(ex, ey),
                        ).animate(elAnimationController);
                      });
                      elAnimationController.forward();
                    },
                    child: Text("Login"),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
