import 'package:flutter/material.dart';
import 'package:flutter_task_2/views/app_bar_view.dart';

class MyAppView extends StatelessWidget {
  const MyAppView({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: AppBarView());
  }
}
