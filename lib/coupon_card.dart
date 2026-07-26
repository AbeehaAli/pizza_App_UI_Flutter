import 'package:flutter/material.dart';

class CouponCard extends StatelessWidget {
  const CouponCard({super.key});

  @override
  Widget build(BuildContext context) {

    return Container(

      margin: const EdgeInsets.only(top: 20),

      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: const Color(0xff1E1E1E),
        borderRadius: BorderRadius.circular(18),
      ),

      child: Column(

        crossAxisAlignment: CrossAxisAlignment.start,

        children: [

          const Text(
            "Apply Coupon",
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 15),

          Row(

            children: [

              Expanded(
                child: TextField(

                  style: const TextStyle(color: Colors.white),

                  decoration: InputDecoration(
                    hintText: "HANGRYCURLS",

                    hintStyle: const TextStyle(color: Colors.grey),

                    filled: true,
                    fillColor: const Color(0xff2A2A2A),

                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 10),

              ElevatedButton(
                onPressed: () {},

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  minimumSize: const Size(90, 55),

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),

                child: const Text(
                  "Apply",
                  style: TextStyle(color: Colors.white),
                ),
              ),

            ],
          ),

        ],
      ),
    );
  }
}