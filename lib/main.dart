import 'package:flutter/material.dart';
import 'package:home_practice/provider_code/counter_screen.dart';
import 'package:home_practice/provider_code/providers/counter_screen_provider.dart';
import 'package:home_practice/provider_code/providers/user_provider.dart';
import 'package:home_practice/provider_code/proxy_provider_screen.dart';
import 'package:home_practice/provider_code/service/user_service.dart';
import 'package:home_practice/provider_code/user_screen.dart';
import 'package:home_practice/screens/home_screen.dart';
import 'package:home_practice/screens/listview_builder.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => CounterScreenProvider()),
        ChangeNotifierProvider(create: (context) => UserProvider()),
        ProxyProvider<UserProvider, UserService>(
          update: (context, userProvider, userService) {
            return UserService(userName: userProvider.name);
          },
        ),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: ProxyProviderScreen());
  }
}
