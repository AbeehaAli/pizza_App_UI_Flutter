import 'package:flutter/material.dart';
import 'package:flutter_pageviewer/custom_dialog_success.dart';

class PaymentCard extends StatelessWidget {
  const PaymentCard({super.key});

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
            "Payment Method",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),

          const SizedBox(height: 18),

          Row(

            children: [

              Image.asset(
                "assets/images/visa.jpeg",
                height: 45,
              ),

              const SizedBox(width: 15),

              const Expanded(
                child: Text(
                  "Visa **** 4587",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                  ),
                ),
              ),

              TextButton(
                onPressed: () {},

                child: const Text(
                  "Change",
                  style: TextStyle(
                    color: Colors.orange,
                  ),
                ),
              ),

            ],
          ),

          SizedBox(height: 20,),
             SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  )
                ),
                onPressed: () {
                showDialog(
                  context: context,
                 builder: (context) {
                   return const CustomDialogSuccess();
                 },
                 );
              }
              , child: Text(
                'Place Order',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold
                ),
              )
              ),
             )

        ],
      ),
    );
  }
}