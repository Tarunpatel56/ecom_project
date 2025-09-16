import 'package:ecom/My%20order/My_order.dart';
import 'package:ecom/checkout/shoping_bag.dart';
import 'package:ecom/firebase_options.dart';
import 'package:ecom/home_page/home_screen.dart';
import 'package:ecom/home_page/main_screen.dart';
import 'package:ecom/search/search_page.dart';
import 'package:ecom/search/search_screen.dart';
import 'package:ecom/swaping/splash_screen.dart';
import 'package:ecom/swaping/swaping_page.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'home_page/home_page.dart';

import 'package:sizer/sizer.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  FirebaseApp app = await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  print(app.name);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return Sizer(
      builder: (context, orientation, screenType) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Flutter Demo',
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          ),
          // home: SearchPage(),
          // home: MainScreen(),
          // home: MyOrder(),
          home: SwapingPage(),
          //  home: SplashScreen(),
        );
      },
    );
  }
}
