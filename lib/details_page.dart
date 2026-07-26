
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class DetailsPage extends StatefulWidget {
  const DetailsPage({super.key});

  @override
  State<DetailsPage> createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage> with SingleTickerProviderStateMixin {
 late AnimationController controller;

 late Animation<Offset> imageAnimation;
 late Animation<Offset> priceAnimation;
 late Animation<double> vegAnimation;
 late Animation<Offset> titleAnimation;
 late Animation<Offset> ratingAnimation;
 late Animation<Offset> descriptionAnimation;
 late Animation<Offset> couponAnimation;

 @override
  void initState() {
    super.initState();

    controller =AnimationController(vsync: this,
    duration: const Duration(milliseconds: 2200),
    );

    imageAnimation =Tween(
      begin: Offset(0, -0.5),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: controller, curve: Interval(0.0, 0.2,curve: Curves.easeInOut),)
    );

     priceAnimation =Tween(
      begin: Offset(-0.5,0),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: controller, curve: Interval(0.15, 0.3,curve: Curves.easeOut),)
    );

     vegAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
     ).animate(
      CurvedAnimation(parent: controller, curve: Interval(0.25, 0.35,curve: Curves.easeIn)));

     titleAnimation =Tween(
      begin: Offset(-0.5, 0),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: controller, curve: Interval(0.3, 0.45,curve: Curves.easeOut),)
    );

     ratingAnimation =Tween(
      begin: Offset(-0.5, 0),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: controller, curve: Interval(0.45, 0.6,curve: Curves.easeOut),)
    );

     descriptionAnimation =Tween(
      begin: Offset(0, 0.4),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: controller, curve: Interval(0.7, 0.85,curve: Curves.easeOut),)
    );

   couponAnimation =Tween(
      begin: Offset(0, 1),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: controller, curve: Interval(0.85, 1.0,curve: Curves.easeOut),)
    );

    controller.forward();

  }

  @override
  void dispose() {
   controller.dispose();
    super.dispose();
  }
  Widget items(String ingredients,double start,double end){
    
    return SlideTransition(
      position:Tween(
        begin: Offset(-0.3, 0),
        end: Offset.zero,
      ).animate(
        CurvedAnimation(parent: controller, curve: Interval(start, end,curve: Curves.easeOut),
        )
      ),
      child: Padding(
        padding:EdgeInsets.symmetric(vertical: 4),
        child: Text(
          ingredients,
          style: TextStyle(
            fontSize: 17,
            color: Colors.grey,
          ),
        ),
         ),
       );
      
  }
  @override
  Widget build(BuildContext context) {
   
    return Scaffold(
      backgroundColor: Colors.black,

      body: SingleChildScrollView(
        child: Stack(
          children: [
            Column(
              children: [
                Row(
                  children: [
                    SlideTransition(
                        position:  priceAnimation,
                      child:
                       Padding(
                         padding: const EdgeInsets.only(left: 25,top: 180),
                         child: RichText(
                          text: TextSpan(
                          children: [
                            TextSpan(
                            text: '\$19',
                          style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                            ),
                            TextSpan(
                              text: '.45',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey,
                                fontWeight: FontWeight.bold,
                              )
                            ),
                          ],
                          ),
                         ),
                       ),
                ),
                    SlideTransition(
                      position: imageAnimation,
                      child: Padding(
                        padding: const EdgeInsets.only(left: 53),
                        child: Image.asset(
                          'assets/images/pizza.jpeg',
                          height: 250,
                        ),
                      ),
                      ),
                  ],
                ),
                
                 FadeTransition(
                        opacity: vegAnimation,
                      child: Padding(
                        padding: const EdgeInsets.only(left: 30),
                        child: Row(
                          children: [
                              Padding(
                                padding: const EdgeInsets.only(top: 3),
                                child: Container(
                                  height: 4,
                                  width: 4,
                                  decoration: const BoxDecoration(
                                    color: Colors.green,
                                    shape: BoxShape.circle
                                  ),
                                ),
                              ),
                            const SizedBox(width: 6,),
                             Text(
                              'VEG',
                              style: TextStyle(
                                color: Colors.grey.shade400,
                                fontWeight: FontWeight.bold,
                                fontSize: 10
                              ),
                            ),
                          ],
                        ),
                      ),
                      ),
                SizedBox(height: 4,),
                SlideTransition(
                        position:  titleAnimation,
                      child: Padding(
                        padding: const EdgeInsets.only(right: 75),
                        child: Text(
                          'Dynamite Philly Cheese\nSteak Pizza',
                          style: TextStyle(
                            fontSize: 24,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      ),
                    
                    SizedBox(height: 10,),
                     SlideTransition(position:  ratingAnimation,
                      child: Padding(
                        padding: const EdgeInsets.only(left: 23),
                        child: const Row(
                          children: [
                            Icon(Icons.star,color: Colors.orange,size: 22),
                            Icon(Icons.star,color: Colors.orange,size: 22),
                            Icon(Icons.star,color: Colors.orange,size: 22),
                            Icon(Icons.star,color: Colors.orange,size: 22),
                            Icon(Icons.star,color: Colors.orange,size: 22),
                              
                            SizedBox(width: 10,),
                              
                            Text(
                              '4.0(40)',
                              style: TextStyle(
                                color: Color.fromARGB(255, 158, 157, 157),
                                fontWeight: FontWeight.w600,
                               
                              ),
                            ),
                          ],
                        ),
                      )
                      ),       
                
              SizedBox(height: 10,),
                Padding(
                  padding: const EdgeInsets.only(left: 25),
                  child: Row(
                    crossAxisAlignment: .start,
                    children: [
                      Expanded(child: 
                      Column(
                        crossAxisAlignment: .start,
                        children: [
                        items('Grilled Chicken', 0.50,0.60),
                        items('Mozzarella', 0.55,0.65),
                        items('Jalapenos', 0.60,0.70),
                        items('Ranch Sauce', 0.65,0.75),
                    
                        ],
                      ),
                      ),
                      SizedBox(width: 15,),
                    
                     Expanded(child: 
                      Column(
                        crossAxisAlignment: .start,
                        children: [
                         items('Oninons', 0.70,0.80),
                        items('American Cheese', 0.75,0.85),
                        items('Oregano', 0.80,0.90),
                    
                        ],
                      ),
                      ),
                  
                    ],
                  ),
                ),
        
                const SizedBox(height: 20,),
                            
                       SlideTransition(position:  descriptionAnimation,
                      child: Padding(
                        padding: const EdgeInsets.only(left: 25),
                        child: Text(
                          'Combination of mozzarella,feta cheese,'
                          'American cheese & rich creamy cheese.',
                          style: TextStyle(
                            fontSize: 15,
                            color: Colors.grey.shade500,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      ),
          SizedBox(height: 30,),
                  SlideTransition(
                        position:  couponAnimation,
                      child: Container(
                        width: 390,
                        height: 70,
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.grey,
                          borderRadius: BorderRadius.only(topLeft: Radius.circular(20),topRight: Radius.circular(20)),
                        ),
                        child: Row(
                          mainAxisAlignment: .spaceBetween,
                          children: [
                            Icon(Icons.local_offer,
                            color: Colors.orange,),
                            
                            SizedBox(width: 10,),
                            
                            Padding(
                              padding: const EdgeInsets.only(right: 50),
                              child: Text(
                                '20% off on orders above \$20',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15
                                ),
                              ),
                            ),
                            
                            Container(
                              height: 50,
                              width: 50,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                color: Colors.deepOrange,
                              ),
                              child: IconButton(onPressed: () {
                                context.push('/CheckoutPage');
                              }, icon: Icon(Icons.add,
                              color: Colors.white,))
                            )
                          ],
                        ),
                      ),
                      ),
                            
                   
                            
                   
        
              ],
            )
          ],
        ),
      ),
    );
  }
} 