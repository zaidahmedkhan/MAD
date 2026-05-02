import 'package:flutter/material.dart';
import 'package:home_practice/screens/listview_builder.dart';
import 'package:home_practice/widgets/custom_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.greenAccent,
        centerTitle: true,
        title: Text("first class", style: TextStyle(color: Colors.blueGrey)),
        leading: Icon(Icons.person_2),
        actions: [
          GestureDetector(
            onTap: (){
              Navigator.push(context, MaterialPageRoute(builder: (context){
                return ListviewBuilderScreen();
              }));
            },
            child: Icon(Icons.person_2)),
          GestureDetector(
            onTap: () {
              debugPrint("button tapped");

            },
            onDoubleTap: () {
              debugPrint("nigga ");
            },
            child: Icon(Icons.headphones),
          ),
          SizedBox(width: 10),
        ],
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              InkWell(
                onDoubleTap: () {
                  debugPrint("nigga ");
                },
                onTap: () {
                  debugPrint("ashar great ");
                },
                onLongPress: () {
                  debugPrint("zaid");
                },
                child: Container(
                  height: 100,
                  width: 150,

                  decoration: BoxDecoration(
                    color: Colors.amber,
                    // borderRadius: BorderRadius.circular(15),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black, // Shadow color (required)
                        offset: Offset(1, 2), // Shadow direction (required)
                        blurRadius: 10, // Softness of shadow
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {},
                child: Container(
                  height: 50,
                  width: 100,
                  decoration: BoxDecoration(color: Colors.lightBlue),
                ),
              ),
              TextButton(onPressed: () {}, child: Text("see more..")),
              SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: CustomWidget(
                  imageUrl:
                      "https://plus.unsplash.com/premium_photo-1776100223695-56aada728d1f?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxmZWF0dXJlZC1waG90b3MtZmVlZHwyMHx8fGVufDB8fHx8fA%3D%3D",
                ),
              ),
              SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: CustomWidget(
                  imageUrl:
                      "https://plus.unsplash.com/premium_photo-1776100223695-56aada728d1f?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxmZWF0dXJlZC1waG90b3MtZmVlZHwyMHx8fGVufDB8fHx8fA%3D%3D",
                ),
              ),
              SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: CustomWidget(
                  imageUrl:
                      "https://plus.unsplash.com/premium_photo-1776100223695-56aada728d1f?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxmZWF0dXJlZC1waG90b3MtZmVlZHwyMHx8fGVufDB8fHx8fA%3D%3D",
                ),
              ),
              SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: CustomWidget(
                  imageUrl:
                      "https://plus.unsplash.com/premium_photo-1776100223695-56aada728d1f?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxmZWF0dXJlZC1waG90b3MtZmVlZHwyMHx8fGVufDB8fHx8fA%3D%3D",
                ),
              ),
              SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: CustomWidget(
                  imageUrl:
                      "https://plus.unsplash.com/premium_photo-1776100223695-56aada728d1f?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxmZWF0dXJlZC1waG90b3MtZmVlZHwyMHx8fGVufDB8fHx8fA%3D%3D",
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
