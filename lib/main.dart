import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite_database/view/add_product.dart';
import 'package:sqflite_database/view/home_page.dart';
import 'package:sqflite_database/view/shopping_list_page.dart';

void main() {
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: HomePage(),
    routes: {'addProduct': (context)=> AddProduct()},);
  }
}
