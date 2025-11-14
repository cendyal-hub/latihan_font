import 'package:flutter/material.dart';

class Listview extends StatelessWidget {
  const Listview({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
            appBar: AppBar(
              title: const Text("Dashboard"),
              actions: const [],
            ),
            body: ListView.separated(
              //jumlah item
              itemCount: 5,
              //padding sekitar list
              padding: EdgeInsets.all(16.0),
              scrollDirection: Axis.vertical,
              itemBuilder: (context, index) {
                return Container(
                  height: 60,
                  color: Colors.blue,
                  child: Center(
                    child: Text(
                      "item ${index + 1}",
                      style: TextStyle(
                      fontFamily: 'Raleway',
                      fontStyle: FontStyle.italic,
                      fontSize: 20),
                      ),
                  ),
                );
              }, 
              separatorBuilder: (context, index){
                return Divider(
                  color: Colors.grey,
                  thickness: 1,
                );
              }, 
              )
          );
  }
}