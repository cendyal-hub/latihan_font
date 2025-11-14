import 'package:flutter/material.dart';
import 'package:week7/pages/listview_sparate_horizontal.dart';
// import 'package:week7/pages/Listview.dart';
// import 'package:week7/pages/MyHomePages.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Custom Fonts',
      theme: ThemeData(fontFamily: 'Raleway'),
      home: ListviewSparateHorizontal(),
      debugShowCheckedModeBanner: false,
    );
  }
}