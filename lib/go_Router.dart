import 'package:flutter_pageviewer/checkout_page.dart';
import 'package:flutter_pageviewer/details_page.dart';
import 'package:flutter_pageviewer/home_page.dart';
import 'package:flutter_pageviewer/onboarding_main.dart';
import 'package:flutter_pageviewer/pizza_vertical_gridview.dart';
import 'package:go_router/go_router.dart';

final GoRouter router=GoRouter(
  
  routes: [
    GoRoute(path: '/',builder: (context, state) => OnboardingMain()),
    GoRoute(path: '/homePage',builder: (context, state) => HomePage()),
    GoRoute(path: '/pizzagridView',builder: (context, state) => pizzagridView()),
    GoRoute(path: '/DetailsPage',builder: (context, state) => DetailsPage()),
    GoRoute(path: '/CheckoutPage',builder: (context, state) => CheckoutPage()),
  ],

  );