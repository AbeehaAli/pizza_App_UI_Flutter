import 'package:flutter/material.dart';
import 'package:flutter_pageviewer/deals_horizontalList.dart';
import 'package:flutter_pageviewer/horizontal_list1.dart';
import 'package:flutter_pageviewer/pizza_horizontal_list.dart';
import 'package:go_router/go_router.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ScrollController controller=ScrollController();
  int selectedIndex =1;

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  final horizonatalScrollList =[
    HorizontalScrollItem(title: 'All'),
    HorizontalScrollItem(title: 'Premium'),
    HorizontalScrollItem(title: 'Favorite'),
    HorizontalScrollItem(title: 'Most Loved'),
    HorizontalScrollItem(title: 'Spicy'),
    HorizontalScrollItem(title: 'Extreme'),
    HorizontalScrollItem(title: 'Smoky Flavour'),

  ];

  

   final pizzaHorizontalScrollList= [
  PizzaHorizontalScrollItem(
    imageURL: "assets/images/pizza1.jpeg",
    name: "Dynamite Cheese Steak Pizza",
    type: "VEG",
    rating: 4.8,
    price: 14.99,
    isFavourite: true
  ),

  PizzaHorizontalScrollItem(
    imageURL: "assets/images/pizza3.jpeg",
    name: "Chicken Ranch Jalapeno Pizza",
    type: "NON-VEG",
    rating: 4.7,
    price: 16.99,
    isFavourite: true
  ),

  PizzaHorizontalScrollItem(
    imageURL: "assets/images/pizza2.jpeg",
    name: "Pepperoni Supreme Pizza",
    type: "NON-VEG",
    rating: 4.9,
    price: 18.50,
    isFavourite: false
  ),


   PizzaHorizontalScrollItem(
    imageURL: "assets/images/pizza1.jpeg",
    name: "Dynamite Cheese Steak Pizza",
    type: "VEG",
    rating: 4.8,
    price: 14.99,
    isFavourite: true
  ),

  PizzaHorizontalScrollItem(
    imageURL: "assets/images/pizza3.jpeg",
    name: "Chicken Ranch Jalapeno Pizza",
    type: "NON-VEG",
    rating: 4.7,
    price: 16.99,
    isFavourite: false
  ),

  PizzaHorizontalScrollItem(
    imageURL: "assets/images/pizza2.jpeg",
    name: "Pepperoni Supreme Pizza",
    type: "NON-VEG",
    rating: 4.9,
    price: 18.50,
    isFavourite: false
  ),
  PizzaHorizontalScrollItem(
    imageURL: "assets/images/pizza1.jpeg",
    name: "Dynamite Cheese Steak Pizza",
    type: "VEG",
    rating: 4.8,
    price: 14.99,
    isFavourite: true
  ),

  
];

final DealsHorizontalScrollList = [
  DealsHorizontalScrollItem(
    name: "Dynamite Philly Cheese Steak Pizza",
    type: "VEG",
  ),
  DealsHorizontalScrollItem(
    name: "Chicken Ranch Jalapeno Pizza",
    type: "NON-VEG",
  ),
  DealsHorizontalScrollItem(
    name: "Pepperoni Feast Pizza",
    type: "NON-VEG",
  ),
   DealsHorizontalScrollItem(
    name: "Dynamite Philly Cheese Steak Pizza",
    type: "VEG",
  ),
  DealsHorizontalScrollItem(
    name: "Chicken Ranch Jalapeno Pizza",
    type: "NON-VEG",
  ),
];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     appBar: AppBar(
      backgroundColor: Colors.black,
      elevation: 0,
      leading: IconButton(onPressed: () {},
       icon: Icon(Icons.menu,
       color: Colors.white,)
       ),
       centerTitle: true,
       title: Text('Pizza Hub',
       style: TextStyle(
        color: Colors.white,
        fontSize: 18
       ),),
      actions: [
        Padding(padding: EdgeInsets.only(right: 16),
        child: Stack(
          children: [
            IconButton(onPressed: (){},
             icon: Icon(Icons.notifications_none,
             color: Colors.white,),
             ),
             Positioned(
              top: 10,
              right: 10,
              child: 
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: Colors.orange,
                    shape: BoxShape.circle
                  ),
                )
             )
          ],
        ),)
      ],
     ),
     backgroundColor: Colors.black,
        body: Center(
          child: Padding(
            padding: const EdgeInsets.only(top: 25),
            child: Column(
              mainAxisAlignment: .start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 157),
                  child: RichText(
                            text: const TextSpan(
                              children: [
                                TextSpan(
                                  text: 'Make Your\n',
                                  style: TextStyle(
                                    color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 25,
                                height: 0.75,
                                  )
                                ),
                               
                                TextSpan(
                                  text: 'Own Pizza Now',
                                  style: TextStyle(
                             color: Colors.white,
                             fontWeight: FontWeight.bold,
                              fontSize: 25,
                            
                             ),
                                )
                              ]
                              
                            )
                          ),
                ),

                SizedBox(height: 15,),
                Container(
                  height: 35,
                  width: 330,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.grey.shade800.withOpacity(0.4),
                    
                  ),
                  child: Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 15),
                        child: Text(
                          'What are you looking for?',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.white
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(right: 15),
                        child: IconButton(onPressed: () => context.push('/pizzagridView'), icon: Icon(Icons.search,
                        size: 15,
                        color: Colors.white,))
                      ),
                      
                    ],
                  ),
                ),


                 SizedBox(height: 20,),
                  SizedBox(
                  height: 30,
                 child: ListView.builder(
                 scrollDirection: Axis.horizontal,
                 itemCount:  horizonatalScrollList.length,
                 itemBuilder: (context, index){
                 return Padding(padding: EdgeInsetsGeometry.only(left: index == 0 ? 20 :0,
                  right: 10),
                  child: HorizontalScroll(items: horizonatalScrollList, index: index,isSelected: selectedIndex == index,
                  onTap: () {
                    setState(() {
                      selectedIndex =index;
                    });
                  },),
              );
            }
            
            ),
          ),

          SizedBox(
            height: 290,
            child: ListView.builder(
              controller: controller,
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              itemCount: pizzaHorizontalScrollList.length,
              itemBuilder: (context, index) {
                return Padding(padding: EdgeInsets.only(
                  left: index == 0 ? 40 : 0,
                  
                ),
                child: PizzaHorizontalList(items: pizzaHorizontalScrollList, index: index, controller: controller),
                );
              },
            ),
          ),

         
           Padding(
                  padding: const EdgeInsets.only(right: 157),
                  child: Text(
                    'Hot Deals Today',
                     style: TextStyle(
                     color: Colors.white,
                     fontWeight: FontWeight.bold,
                     fontSize: 25,
                    height: 0.75,
                  ),
                 
                          ),
                ),

          SizedBox(height: 20,),
          SizedBox(
            height: 90,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: DealsHorizontalScrollList.length,
              itemBuilder:(context, index) {
                return Padding(
                  padding: EdgeInsets.only(
                    left: index == 0 ? 25 :0,
                  
                  ),
                  child: DealsHorizontallist(items: DealsHorizontalScrollList, index: index),
                );
              },
               ),
          ),


          
              ],
              
            ),
          ),
        ) ,
    );
  }
}