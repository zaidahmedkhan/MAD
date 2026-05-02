// normal List view Builder

// import 'package:flutter/material.dart';

// class ListviewBuilderScreen extends StatelessWidget {
//   const ListviewBuilderScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("List View Builder", style: TextStyle())),
//       body: ListView.builder(
//         itemCount: 50,
//         // scrollDirection: Axis.horizontal,

//         itemBuilder: (context, index) {
//           //   return ListTile(
//           //     leading: Container(
//           //       height: 42,
//           //       width: 42,
//           //       child: Center(child: Text(index.toString())),
//           //     ),
//           //     title: Text("zaid Ahmed Khan"),
//           //     subtitle: Text("Male"),
//           //     trailing: Icon(Icons.person_2),
//           //   );
//           return Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: Container(
//               height: 80,
//               width: 80,
//               decoration: BoxDecoration(color: Colors.lightBlue),
//               child: Row(
//                 // mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text(index.toString()),
//                   SizedBox(width: 30),
//                   Text("name"),
//                   Spacer(),
//                   Icon(Icons.person_2),
//                   SizedBox(width: 30),
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }

// multiple scrolling in one screen

import 'package:flutter/material.dart';
import 'package:home_practice/screens/third_screen.dart';

class ListviewBuilderScreen extends StatelessWidget {
  const ListviewBuilderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => ThirdScreen()),
            );
          },
          child: Icon(Icons.add),
        ),
        title: Text("List View Builder", style: TextStyle()),
      ),
      body: Column(
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                Container(
                  height: 50,
                  width: 300,
                  decoration: BoxDecoration(color: Colors.red),
                ),
                SizedBox(width: 10),
                Container(
                  height: 50,
                  width: 300,
                  decoration: BoxDecoration(color: Colors.red),
                ),
                SizedBox(width: 10),
                Container(
                  height: 50,
                  width: 300,
                  decoration: BoxDecoration(color: Colors.red),
                ),
                SizedBox(width: 10),
                Container(
                  height: 50,
                  width: 300,
                  decoration: BoxDecoration(color: Colors.red),
                ),
                SizedBox(width: 10),
                Container(
                  height: 50,
                  width: 300,
                  decoration: BoxDecoration(color: Colors.red),
                ),
                SizedBox(width: 10),
                Container(
                  height: 50,
                  width: 300,
                  decoration: BoxDecoration(color: Colors.red),
                ),
                SizedBox(width: 10),
              ],
            ),
          ),
          SizedBox(height: 30),
          Text("staic Text", style: TextStyle(fontSize: 24)),
          Expanded(
            child: ListView.builder(
              itemCount: 50,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    height: 80,
                    width: 80,
                    decoration: BoxDecoration(color: Colors.lightBlue),
                    child: Row(
                      // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(index.toString()),
                        SizedBox(width: 30),
                        Text("name"),
                        Spacer(),
                        Icon(Icons.person_2),
                        SizedBox(width: 30),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
