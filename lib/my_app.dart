import 'package:flutter/material.dart';
import 'package:product_collection/screens/product_page.dart';

class MyApp extends StatelessWidget{
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
   return MaterialApp(
     debugShowCheckedModeBanner: false,
     home: ProductPage(),
   );
  }

}