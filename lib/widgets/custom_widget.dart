import 'package:flutter/material.dart';

class CustomWidget extends StatelessWidget {
  final String imageUrl;
  const CustomWidget({super.key, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(child: Image.network(imageUrl)),
        Container(height: 32, width: 32, color: Colors.amber),
        Positioned(
          top: 20,
          left: 30,
          child: Container(height: 16, width: 16, color: Colors.green),
        ),

        
      ],
    );
  }
}
