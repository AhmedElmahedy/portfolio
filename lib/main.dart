import 'package:flutter/material.dart';
import 'package:portfolio/sections/home_page.dart';

void main() {
  runApp(MyPortfolioApp());
}

class MyPortfolioApp extends StatelessWidget {
  const MyPortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(

        debugShowCheckedModeBanner: false,
        title: 'Ahmed Portfolio',
        theme: ThemeData.dark(),
        home: HomePage());
  }
}
