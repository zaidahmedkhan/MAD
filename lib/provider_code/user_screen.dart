import 'package:flutter/material.dart';
import 'package:home_practice/provider_code/providers/counter_screen_provider.dart';
import 'package:home_practice/provider_code/providers/user_provider.dart';
import 'package:provider/provider.dart';

class UserScreen extends StatelessWidget {
  UserScreen({super.key});

  TextEditingController nameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final counter = Provider.of<UserProvider>(context, listen: false).counter;

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text("name", style: TextStyle(fontSize: 50)),

            Selector<UserProvider, String>(
              selector: (context, userProvider) => userProvider.name,
              builder: (context, userProvider, child) {
                return Text(userProvider, style: TextStyle(fontSize: 30));
              },
            ),

            TextField(
              controller: nameController,
              onSubmitted: (value) {
                context.read<UserProvider>().changeName(nameController.text);
              },
            ),
          ],
        ),
      ),
      floatingActionButton: IconButton(
        onPressed: () {
          context.read<UserProvider>().incrementCounter();
        },
        icon: Icon(Icons.add),
      ),
    );
  }
}
