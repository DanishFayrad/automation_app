import 'package:flutter/material.dart';
import 'screens/kuaishou_ids/kuaishou_ids_screen.dart';
import 'screens/account_selection/account_selection_screen.dart';
import 'screens/select_channels/select_channels_screen.dart';
import 'screens/upload_queue/upload_queue_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Jerry SMM',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        fontFamily: 'Roboto',
        scaffoldBackgroundColor: Colors.black,
        primarySwatch: Colors.blue,
      ),
      home: const AccountSelectionScreen(),
    );
  }
}