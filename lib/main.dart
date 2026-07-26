import 'package:flutter/material.dart';
import 'package:flutter_pageviewer/checkout_page.dart';
import 'package:flutter_pageviewer/deliveryform.dart';
import 'package:flutter_pageviewer/details_page.dart';
import 'package:flutter_pageviewer/go_Router.dart';
import 'package:flutter_pageviewer/home_page.dart';
import 'package:flutter_pageviewer/on_boarding_page1.dart';
import 'package:flutter_pageviewer/on_boarding_page2.dart';
import 'package:flutter_pageviewer/on_boarding_page3.dart';
import 'package:flutter_pageviewer/onboarding_main.dart';
import 'package:flutter_pageviewer/pizza_vertical_gridview.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  
  @override
  Widget build(BuildContext context) {
     return 
    
    MaterialApp.router(
      title: 'Pizza App',
      debugShowCheckedModeBanner: false,
      routerConfig: router,
      
      
    );
  }
}



  
