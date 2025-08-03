import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:telead_by_harsh/provider/intro.controller.dart';
import 'package:telead_by_harsh/view/splashScreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

 
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => IntroProvider()),
      ],
      child: MaterialApp(
        title: 'Flutter Demo',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
         
          
        ),
        home: const Splashscreen(),
      ),
    );
  }
}

