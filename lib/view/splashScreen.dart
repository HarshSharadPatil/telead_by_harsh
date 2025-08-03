import 'package:flutter/material.dart';
import 'package:telead_by_harsh/constants/colors.dart';
import 'package:telead_by_harsh/constants/static_size.dart';
import 'package:telead_by_harsh/view/intro.screen.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {
  @override
  void initState() {
    Future.delayed(Duration(seconds: 3), () {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) =>  IntroScreen()));
    });
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.DarkBlue,
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Stack(
          children: [
            
            Center(
              child: Container(
                width: StaticSize.w(282, context),
                height: StaticSize.h(285, context),
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  border: Border.all(
                    color: AppColors.white,
                    width: 3,
                  ),
                  shape: BoxShape.circle,
                ),
              ),
            ),
            Positioned(
              top: StaticSize.hp(0.072, context),
              child:  Image.asset("assets/SHAPE.png" ,height: StaticSize.h(660, context),width: StaticSize.w(370, context),)),
                          Positioned(
              top: StaticSize.h(307, context),
              left: StaticSize.w(123, context),
              child:  Image.asset("assets/LOGO.png" ,height: StaticSize.h(188, context),width: StaticSize.w(116, context),)),
          ],
        ),
      )
    );
  }
}