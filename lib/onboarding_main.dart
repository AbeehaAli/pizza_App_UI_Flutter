import 'package:flutter/material.dart';
import 'package:flutter_pageviewer/on_boarding_page1.dart';
import 'package:flutter_pageviewer/on_boarding_page2.dart';
import 'package:flutter_pageviewer/on_boarding_page3.dart';

class OnboardingMain extends StatefulWidget {
  const OnboardingMain({super.key});

  @override
  State<OnboardingMain> createState() => _OnboardingMainState();
}

class _OnboardingMainState extends State<OnboardingMain> {
   final PageController pageController =PageController();
  

  
  
  @override
  void dispose() {
    pageController.dispose();
    
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
     body: PageView(
      controller: pageController,
      physics: BouncingScrollPhysics(),
      children: [
        OnBoardingPage1(controller: pageController,),
        OnBoardingPage2(controller: pageController,),
        OnBoardingPage3(controller: pageController,)
      ],
     ), 
    );
  }
}