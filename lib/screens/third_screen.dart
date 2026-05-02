import 'package:flutter/material.dart';
import 'package:home_practice/screens/home_screen.dart';
import 'package:home_practice/screens/listview_builder.dart';

class ThirdScreen extends StatelessWidget {
  const ThirdScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(body: Center(child: InkWell(
      onTap: (){
        //  Navigator.pop(context);     // (pops to back route)
        // Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => ListviewBuilderScreen()));
        Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => HomeScreen()), (route) => false);
      },
      child: Text("Babu screen"))));
  }
}
