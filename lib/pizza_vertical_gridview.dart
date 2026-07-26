import 'package:flutter/material.dart';
import 'package:flutter_pageviewer/horizontal_list1.dart';
import 'package:flutter_pageviewer/pizza_vertical_gridlist.dart';
import 'package:go_router/go_router.dart';

class pizzagridView extends StatefulWidget {
  const pizzagridView({super.key});

  @override
  State<pizzagridView> createState() => _pizzagridViewState();
}

class _pizzagridViewState extends State<pizzagridView> {
  final ScrollController controller=ScrollController();
  final ValueNotifier<double> scrollOffset =ValueNotifier(0);
  int selectedIndex =1;

 @override
void initState() {
  super.initState();
  controller.addListener(() {
    scrollOffset.value = controller.offset;
  });
}

  @override
  void dispose() {
    controller.dispose();
    scrollOffset.dispose();
    super.dispose();
  }

  final GridScrollList =[
    HorizontalScrollItem(title: 'All'),
    HorizontalScrollItem(title: 'Premium'),
    HorizontalScrollItem(title: 'Favorite'),
    HorizontalScrollItem(title: 'Most Loved'),
    HorizontalScrollItem(title: 'Spicy'),
    HorizontalScrollItem(title: 'Extreme'),
    HorizontalScrollItem(title: 'Smoky Flavour'),

  ];

  

   final pizzaGridScrollList= [
  PizzaGridScrollItem(
    imageURL: "assets/images/pizza1.jpeg",
    name: "Dynamite Cheese Steak Pizza",
    type: "VEG",
    rating: 4.8,
    price: 14.99,
    isFavourite: true
  ),

  PizzaGridScrollItem(
    imageURL: "assets/images/pizza3.jpeg",
    name: "Chicken Ranch Jalapeno Pizza",
    type: "NON-VEG",
    rating: 4.7,
    price: 16.99,
    isFavourite: true
  ),

  PizzaGridScrollItem(
    imageURL: "assets/images/pizza2.jpeg",
    name: "Pepperoni Supreme Pizza",
    type: "NON-VEG",
    rating: 4.9,
    price: 18.50,
    isFavourite: false
  ),


   PizzaGridScrollItem(
    imageURL: "assets/images/pizza1.jpeg",
    name: "Dynamite Cheese Steak Pizza",
    type: "VEG",
    rating: 4.8,
    price: 14.99,
    isFavourite: true
  ),

  PizzaGridScrollItem(
    imageURL: "assets/images/pizza3.jpeg",
    name: "Chicken Ranch Jalapeno Pizza",
    type: "NON-VEG",
    rating: 4.7,
    price: 16.99,
    isFavourite: false
  ),

  PizzaGridScrollItem(
    imageURL: "assets/images/pizza2.jpeg",
    name: "Pepperoni Supreme Pizza",
    type: "NON-VEG",
    rating: 4.9,
    price: 18.50,
    isFavourite: false
  ),

  PizzaGridScrollItem(
    imageURL: "assets/images/pizza4.jpeg",
    name: "Cheese Burst Pizza",
    type: "VEG",
    rating: 4.6,
    price: 13.99,
     isFavourite: false
  ),

  PizzaGridScrollItem(
    imageURL: "assets/images/pizza1.jpeg",
    name: "Dynamite Cheese Steak Pizza",
    type: "VEG",
    rating: 4.8,
    price: 14.99,
    isFavourite: true
  ),

  PizzaGridScrollItem(
    imageURL: "assets/images/pizza3.jpeg",
    name: "Chicken Ranch Jalapeno Pizza",
    type: "NON-VEG",
    rating: 4.7,
    price: 16.99,
    isFavourite: true
  ),

  PizzaGridScrollItem(
    imageURL: "assets/images/pizza2.jpeg",
    name: "Pepperoni Supreme Pizza",
    type: "NON-VEG",
    rating: 4.9,
    price: 18.50,
    isFavourite: false
  ),


   PizzaGridScrollItem(
    imageURL: "assets/images/pizza1.jpeg",
    name: "Dynamite Cheese Steak Pizza",
    type: "VEG",
    rating: 4.8,
    price: 14.99,
    isFavourite: true
  ),

  PizzaGridScrollItem(
    imageURL: "assets/images/pizza3.jpeg",
    name: "Chicken Ranch Jalapeno Pizza",
    type: "NON-VEG",
    rating: 4.7,
    price: 16.99,
    isFavourite: false
  ),

  PizzaGridScrollItem(
    imageURL: "assets/images/pizza2.jpeg",
    name: "Pepperoni Supreme Pizza",
    type: "NON-VEG",
    rating: 4.9,
    price: 18.50,
    isFavourite: false
  ),

  PizzaGridScrollItem(
    imageURL: "assets/images/pizza4.jpeg",
    name: "Cheese Burst Pizza",
    type: "VEG",
    rating: 4.6,
    price: 13.99,
     isFavourite: false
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
        body: CustomScrollView(
  controller: controller,
  slivers: [

    SliverToBoxAdapter(
      child: SizedBox(height: 15),
    ),

    SliverToBoxAdapter(
      child: Center(
        child: Container(
          height: 35,
          width: 330,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: Colors.grey.shade800.withOpacity(0.4),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Padding(
                padding: EdgeInsets.only(left: 15),
                child: Text(
                  "What are you looking for?",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(right: 15),
                child: Icon(
                  Icons.search,
                  color: Colors.white,
                  size: 15,
                ),
              )
            ],
          ),
        ),
      ),
    ),

    SliverToBoxAdapter(
      child: SizedBox(height: 20),
    ),

    SliverToBoxAdapter(
      child: SizedBox(
        height: 30,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: GridScrollList.length,
          itemBuilder: (context, index) {
            return Padding(
              padding: EdgeInsets.only(
                left: index == 0 ? 20 : 0,
                right: 10,
              ),
              child: HorizontalScroll(
                items: GridScrollList,
                index: index,
                isSelected: selectedIndex == index,
                onTap: () {
                  setState(() {
                    selectedIndex = index;
                  });
                },
              ),
            );
          },
        ),
      ),
    ),

    SliverPadding(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      sliver: SliverGrid(
        delegate: SliverChildBuilderDelegate(
          (context, index) {
            return GestureDetector(
              onTap: () {
                context.push('/DetailsPage');
              },
              child: Padding(
                padding: EdgeInsets.only(left: 11),
                child: PizzaGridList(
                  items: pizzaGridScrollList,
                  index: index,
                  scrollOffset: scrollOffset,
                ),
              ),
            );
          },
          childCount: pizzaGridScrollList.length,
        ),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 0,
          childAspectRatio: 0.62,
        ),
      ),
    ),
  ],
),
        //
        //
        //
        //
        //
        // SingleChildScrollView(
        //   controller: controller,

        //   child: Center(
        //     child: Padding(
        //       padding: const EdgeInsets.only(top: 0),
        //       child: Column(
        //         mainAxisAlignment: .start,
        //         children: [
          
        //           SizedBox(height: 15,),
        //           Container(
        //             height: 35,
        //             width: 330,
        //             decoration: BoxDecoration(
        //               borderRadius: BorderRadius.circular(10),
        //               color: Colors.grey.shade800.withOpacity(0.4),
                      
        //             ),
        //             child: Row(
        //               mainAxisAlignment: .spaceBetween,
        //               children: [
        //                 Padding(
        //                   padding: const EdgeInsets.only(left: 15),
        //                   child: Text(
        //                     'What are you looking for?',
        //                     style: TextStyle(
        //                       fontSize: 12,
        //                       color: Colors.white
        //                     ),
        //                   ),
        //                 ),
        //                 Padding(
        //                   padding: const EdgeInsets.only(right: 15),
        //                   child: Icon(Icons.search,
        //                   color: Colors.white,
        //                   size: 15,),
        //                 ),
                        
        //               ],
        //             ),
           
          
                  
        //           ),
        //            SizedBox(height: 20,),
        //             SizedBox(
        //             height: 30,
        //            child: ListView.builder(
        //            scrollDirection: Axis.horizontal,
        //            itemCount:  GridScrollList.length,
        //            itemBuilder: (context, index){
        //            return Padding(padding: EdgeInsetsGeometry.only(left: index == 0 ? 20 :0,
        //             right: 10),
        //             child: HorizontalScroll(items: GridScrollList, index: index,isSelected: selectedIndex == index,
        //             onTap: () {
        //               setState(() {
        //                 selectedIndex =index;
        //               });
        //             },),
        //         );
        //       }
              
        //       ),
        //     ),
          
        //     GridView.builder(
        //       shrinkWrap: true,
        //       physics: const NeverScrollableScrollPhysics(),
        //       padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 20),
        //       itemCount: pizzaGridScrollList.length,
        //       gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        //         crossAxisCount:2,
        //         crossAxisSpacing: 16,
        //         mainAxisSpacing: 0,
        //         childAspectRatio: 0.62,
                
        //          ),
        //          itemBuilder: (context, index) {
        //            return GestureDetector(
        //             onTap: () {
        //               context.push('/DetailsPage');
        //             },
        //             child: Padding(
        //               padding: const EdgeInsets.only(left: 11),
        //               child: PizzaGridList(items: pizzaGridScrollList, index: index, scrollOffset :scrollOffset),
        //             ));
        //          },
        //       ),
        //         ],
                
        //       ),
        //     ),
        //   ),
        // ) ,
    );
  }
}