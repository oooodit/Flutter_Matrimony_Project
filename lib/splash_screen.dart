import 'dart:async';
import 'package:flutter/material.dart';
import 'dashboard.dart';

class SplashScreen extends StatefulWidget
{
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState()
  {
    super.initState();
    Timer(Duration(seconds: 1),()
    {
      Navigator.pushReplacement(
          context, MaterialPageRoute(
        builder: (context)=>Dashboard(),
      )
      );
    });
  }

  @override
  Widget build(BuildContext context)
  {
    return Scaffold(
      body: Container(
        color: Colors.white,
        child: Center(
          child:
          Text("Matrimony",
            style: TextStyle(
              color: Colors.red,
              fontSize: 50,
              fontWeight: FontWeight.bold
          ),)
        ),
      ),
    );
  }
}