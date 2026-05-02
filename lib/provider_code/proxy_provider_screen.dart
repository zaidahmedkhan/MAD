import 'package:flutter/material.dart';
import 'package:home_practice/provider_code/providers/user_provider.dart';
import 'package:home_practice/provider_code/service/user_service.dart';
import 'package:provider/provider.dart';

class ProxyProviderScreen extends StatelessWidget {
  const ProxyProviderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [Text(context.watch<UserService>().greeting)],
      ),

      floatingActionButton: IconButton(
        onPressed: () {
          context.read<UserProvider>().changeName("zaid");
        },
        icon: Icon(Icons.add),
      ),
    );
  }
}
