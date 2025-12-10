import 'package:flutter/material.dart';
import 'package:task_1/views/app_bar_view.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, home: AppBarView());
  }
}
