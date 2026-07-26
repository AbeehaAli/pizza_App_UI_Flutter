import 'package:flutter/material.dart';

class DealsHorizontalScrollItem {
  final String name;
  final String type;

  DealsHorizontalScrollItem ({
    required this.name,
    required this.type,
  });
}

class DealsHorizontallist extends StatefulWidget {
  final List<DealsHorizontalScrollItem> items;
  final int index;
  const DealsHorizontallist({super.key,required this.items,required this.index});

  @override
  State<DealsHorizontallist> createState() => _DealsHorizontallistState();
}

class _DealsHorizontallistState extends State<DealsHorizontallist> {
  @override
  Widget build(BuildContext context) {
    final item =widget.items[widget.index];
    return Container(
      width: 210,
      
      margin: const EdgeInsets.only(right: 12),
      decoration: BoxDecoration(
        color: Color(0xff3A414A),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.white.withOpacity(0.05),
            blurRadius: 10,
            offset: Offset(0, 5),
          )
        ]
      ),
      child: Padding(
        padding: const EdgeInsets.only(top: 10,left: 10),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Row(
              children: [
               Icon(
                Icons.circle,
                size: 8,
                color: item.type == 'VEG' ? Colors.green :Colors.red,
               ),
               const SizedBox(width: 5,),
        
               Text(
                item.type,
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
               ),
              ],
            ),
        
            const SizedBox(height: 7,),
        
            Text(
              item.name,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 15,
             ),
            )
          ],
        ),
      ),
    );
  }
}