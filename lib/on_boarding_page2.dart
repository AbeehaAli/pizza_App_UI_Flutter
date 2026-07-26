import 'package:flutter/material.dart';

class OnBoardingPage2 extends StatefulWidget {
  final PageController controller;
  const OnBoardingPage2({super.key,required this.controller});

  @override
  State<OnBoardingPage2> createState() => _OnBoardingPage2State();
}

class _OnBoardingPage2State extends State<OnBoardingPage2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
       body: Stack(
         children: [ 
               Positioned.fill(
                  child: Image.asset('assets/images/screen2.jpeg',
                  fit: BoxFit.cover
                  ),
                  ),
                  SafeArea(
                    child:Padding(padding: 
                    const EdgeInsets.symmetric(horizontal: 25,vertical: 20),
                    child: Column(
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
                            const SizedBox(height: 20,),
                      

                      RichText(
                        text: const TextSpan(
                          children: [
                            TextSpan(
                              text: 'Customize\n',
                              style: TextStyle(
                                color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 35,
                            height: 0.75,
                              )
                            ),
                           
                            TextSpan(
                              text: 'Every Slice',
                              style: TextStyle(
                         color: Colors.deepOrange,
                         fontWeight: FontWeight.bold,
                          fontSize: 35,
                        
                         ),
                            )
                          ]
                          
                        )
                      ),
                      
                        
                       
                         const SizedBox(height: 10,),
                         SizedBox(
                          width: 220,
                          child: Text(
                            'Choose crust,toppings,\ncheese,sauces and\nmake the pizza exactly\nhow you love it.',
                            style: TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            height: 1.5
                          ),
                         ),
                         ),
                          
                        const Spacer(),

                        Row(
                          mainAxisAlignment: .center,
                          children: [
                            dot(false),
                            dot(true),
                            dot(false),
                          ],
                        ),
                        const SizedBox(height: 30,),

                        Row(
                          mainAxisAlignment: .spaceBetween,
                          children: [
                            Row(
                              children: [
                                InkWell(
                                  onTap: () {
                                    widget.controller.previousPage(duration: 
                                    const Duration(milliseconds: 400),
                                     curve: Curves.easeInOut);
                                  },
                                  borderRadius: BorderRadius.circular(30),
                                  child: CircleAvatar(
                                    radius: 28,
                                    backgroundColor: Colors.black54,
                                    child: Icon(
                                      Icons.arrow_back,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              
                              
                            
                          ],
                        ),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.deepOrange,
                            minimumSize: const Size(130, 55),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(35),
                            ),
                          ),
                          onPressed: () {
                            widget.controller.nextPage(duration: const Duration(
                            milliseconds: 400), 
                          curve: Curves.easeInOut);
                          },
                           child: Row(
                            children: [
                              Text(
                                'Next',
                                style: TextStyle(
                                  fontSize: 22,
                                  color: Colors.white,
                                ),
                              ),
                              SizedBox(width: 10,),
                              Icon(
                                Icons.arrow_forward,
                                color: Colors.white,
                              ),
                            ],
                           ),
                           ),
              ],
            ),
          ],
          ),
        ),
       ),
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
