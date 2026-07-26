import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class OnBoardingPage3 extends StatefulWidget {
  final PageController controller;
  const OnBoardingPage3({super.key,required this.controller});

  @override
  State<OnBoardingPage3> createState() => _OnBoardingPage3State();
}

class _OnBoardingPage3State extends State<OnBoardingPage3> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
                  child: Image.asset('assets/images/screen3.jpeg',
                  fit: BoxFit.cover
                  ),
                  ),
                  SafeArea(child: 
                  Padding(padding: 
                  EdgeInsets.symmetric(horizontal: 25,vertical: 20),
                  child:  Column(
                    crossAxisAlignment: .start,
                    children: [
                      Align(
                              alignment: .topRight,
                              child: 
                                 Text(
                                  'Skip',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 15,
                                  ),
                                ),
                                ),
                       Padding(
                         padding: const EdgeInsets.only(top: 40),
                         child: Align(
                          alignment: .center,
                          child: 
                           RichText(
                          text: const TextSpan(
                            children: [
                              TextSpan(
                                text: 'Fast Delivery\n',
                                style: TextStyle(
                                  color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 34,
                              height: 0.75,
                                )
                              ),
                             
                              TextSpan(
                                text: 'Hot & Fresh',
                                style: TextStyle(
                           color: Colors.deepOrange,
                           fontWeight: FontWeight.bold,
                            fontSize: 36,
                          
                           ),
                          ),
                            ],
                            
                          )
                                               ),
                                              
                         ),
                       ) ,

                       const SizedBox(height: 10,),
                       Center(
                         child: const Text(
                          'Hot and delicious pizzas\ndelivered in just a few\nminutes.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                             color: Colors.white,
                              fontSize: 15,
                              height: 1.5
                          ),
                         ),
                       ),

                       const Spacer(),
                       
                         Row(
                          mainAxisAlignment: .center,
                          children: [
                            dot(false),
                            dot(false),
                            dot(true),
                          ],
                        ),
                        const SizedBox(height: 30,), 

                        Center(
                          child: SizedBox(
                                              width: 300,
                                              height: 50,
                                              child: ElevatedButton(
                                                onPressed: () => context.push('/homePage'),
                                                style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.deepOrange,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(35),
                          ),
                                                ),
                                                child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const [
                            Text(
                              "Get Started",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            SizedBox(width: 15),
                            Icon(
                              Icons.arrow_forward,
                              color: Colors.white,
                              size: 25,
                            ),
                          ],
                                                ),
                                              ),
                                            ),
                        ),         
                    ],
                  ),
                            
                            
                  ),
                  
                  )
        ],
      ),
    );
  }
   Widget dot(bool active ){
            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 4),
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: active ? Colors.orange : Colors.grey,
                shape: BoxShape.circle
              ),
            );
          }
}