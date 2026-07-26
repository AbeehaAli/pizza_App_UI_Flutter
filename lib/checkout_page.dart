import 'package:flutter/material.dart';
import 'package:flutter_pageviewer/coupon_card.dart';
import 'package:flutter_pageviewer/deliveryform.dart';
import 'package:flutter_pageviewer/order_summary.dart';
import 'package:flutter_pageviewer/payment_method.dart';

const Color backgroundColor = Color(0xff121212);
const Color cardColor = Color(0xff1E1E1E);
const Color orange= Color(0xffFF8A00);


class CheckoutPage extends StatefulWidget {
  const CheckoutPage({super.key});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: backgroundColor,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(onPressed: () {
          Navigator.pop(context);
        }, icon: Icon(Icons.arrow_back_ios_new,
        color: Colors.white
        ),
        ),
        title: Text(
          'Checkout',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
      ),

      body: Form(
        key: formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(10),
         child: Column(
           children: [
             Deliveryform(),
             OrderSummary(),
             CouponCard(),
             PaymentCard(),
           ],
         ),

        )
      ),
    );
  }
}