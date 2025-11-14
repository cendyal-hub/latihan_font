import 'package:flutter/material.dart';

class MyHomePages extends StatelessWidget {
  const MyHomePages({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
            appBar: AppBar(
              title: const Text("Custom Fonts"),
            ),
            body: Center(
              child: Text(
                "Hello EveryBody",
                style: TextStyle(
                  fontFamily: 'Raleway',
                  fontStyle: FontStyle.italic,
                ),
                ),
            ),
          );
  }
}