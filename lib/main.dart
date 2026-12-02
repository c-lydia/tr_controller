import 'package:flutter/material.dart';

import 'theme/app_theme.dart';
import 'pages/homepage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TR Controller',
      theme: AppTheme.dark,
      home: const MyHomePage(),
    );
  }
}
