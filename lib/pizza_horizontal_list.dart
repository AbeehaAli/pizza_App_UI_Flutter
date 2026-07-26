import 'package:flutter/material.dart';

class PizzaHorizontalScrollItem {
  final String imageURL;
  final String name;
  final String type;
  final double rating;
  final double price;
  bool isFavourite;

  PizzaHorizontalScrollItem ({
    required this.imageURL,
    required this.name,
    required this.type,
    required this.rating,
    required this.price,
    required this.isFavourite
  });
}

class PizzaHorizontalList extends StatefulWidget {
  final List<PizzaHorizontalScrollItem> items;
  final int index;
  final ScrollController controller;
  const PizzaHorizontalList({super.key,required this.items,required this.index,required this.controller});

  @override
  State<PizzaHorizontalList> createState() => _PizzaHorizontalListState();
}

class _PizzaHorizontalListState extends State<PizzaHorizontalList> {
  @override
  Widget build(BuildContext context) {
    final item =widget.items[widget.index];
    return AnimatedBuilder(
      animation: widget.controller,
       builder:(context, child) {
         double rotation =0;
         if(widget.controller.hasClients){
          const double cardwidth =225.0;
          final double currentPage = widget.controller.offset / cardwidth;
          final double difference = widget.index - currentPage;
        

          rotation = (-difference * 0.65).clamp(-0.75, 0.75);
         }
         return SizedBox(
          width: 225,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
             Positioned(
              top: 70,
              child: Container(
                width: 175,
                height: 200,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(color: Colors.white.withOpacity(0.12),
                    blurRadius: 18,
                    spreadRadius: 1,
                    offset: Offset(0, 8),
                    ),
                  ]
                ),
                child: Padding(padding: const EdgeInsets.only(
                  left: 18,
                  right: 18,
                  top: 100,
                  bottom: 18,
                  ),
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.circle,
                          color: item.type =='VEG'  ? Colors.green : Colors.red,
                          size: 13,
                          ),
                          SizedBox(width: 5),
                          Text(
                            item.type,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10,),
                      Text(
                        item.name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 17,
                          height: 1.2,
                          color: Colors.black
                        ),
                      ),
                     
                    ],
                  ),
                ),
              )
             ),
             Positioned(
              top: 85,
              left: 15,
              child:Icon(Icons.favorite_border,
              size: 21,
              color: Colors.grey,
              ),
               ),

               
              Positioned(
                top: -25,
                left: 55,
                child: Transform(
                  alignment: Alignment.center,
                  transform: Matrix4.identity()
                  ..rotateZ(rotation),
                  child: Image.asset(
                    item.imageURL,
                    width: 140,
                    
                  ),
                )
              ),

            ],
          ),
         );
       },
       );
  }
}