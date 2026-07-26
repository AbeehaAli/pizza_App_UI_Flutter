import 'package:flutter/material.dart';

class PizzaGridScrollItem {
  final String imageURL;
  final String name;
  final String type;
  final double rating;
  final double price;
  bool isFavourite;

  PizzaGridScrollItem ({
    required this.imageURL,
    required this.name,
    required this.type,
    required this.rating,
    required this.price,
    required this.isFavourite
  });
}

class PizzaGridList extends StatefulWidget {
  final List<PizzaGridScrollItem> items;
  final int index;
  final ValueNotifier<double> scrollOffset;
  const PizzaGridList({super.key,required this.items,required this.index,required this.scrollOffset});

  @override
  State<PizzaGridList> createState() => _PizzaGridListState();
}

class _PizzaGridListState extends State<PizzaGridList> {
  @override
  Widget build(BuildContext context) {
    final item =widget.items[widget.index];
    return ValueListenableBuilder(valueListenable: widget.scrollOffset,
     builder: (context, offset, child) {
      print(offset);
      double rotation =0;
       const double  itemHeight = 280.0;

       final double currentRow = offset / itemHeight;

       final int row =widget.index ~/ 2;
       final double difference = row - currentRow;
       rotation = (difference * 0.9).clamp(-1.0, 1.0);
         
         return SizedBox(
          width: 165,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
             Positioned(
              top: 70,
              child: Container(
                width: 140,
                height: 190,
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
                top: 5,
                left: 50,
                child: Transform(
                  alignment: Alignment.center,
                  transform: Matrix4.identity()
                  ..rotateZ(rotation),
                  child: Image.asset(
                    item.imageURL,
                    width: 120,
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