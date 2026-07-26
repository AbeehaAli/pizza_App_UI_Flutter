import 'package:flutter/material.dart';

class HorizontalScrollItem {
  String title;


  HorizontalScrollItem({
    required this.title
   
  });

}

class HorizontalScroll extends StatefulWidget {
  final List<HorizontalScrollItem> items;
  final int index;
  final bool isSelected;
  final VoidCallback onTap;
  
   HorizontalScroll({super.key,required this.items,required this.index,required this.isSelected,required this.onTap});
   
  @override
  State<HorizontalScroll> createState() => _HorizontalScrollState();
}

class _HorizontalScrollState extends State<HorizontalScroll> {
  @override
  Widget build(BuildContext context) {
    final item =widget.items[widget.index];
    return  GestureDetector(
      onTap: widget.onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.symmetric(horizontal: 20),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: widget.isSelected ? Colors.grey.shade800 : Colors.transparent,
        ),
        child: Text(
          item.title,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color:widget.isSelected ?Colors.white : Colors.grey
          ),
        ),
    )
    );
    
    
    // Container(
    //   height: 30,
    //   width: 100,
    //   padding: const EdgeInsets.symmetric(horizontal: 5),
    //   decoration: BoxDecoration(
    //     borderRadius: BorderRadius.circular(10),
    //     border: Border.all(color: Colors.grey.shade400),
    //     color: Colors.white
    //   ),
    //   child: Text('${item.title}',
    //   style: TextStyle(
    //     fontSize: 11,
    //     fontWeight: FontWeight.bold,
    //     color: Colors.white,
    //   ),),
    // );
  }
}