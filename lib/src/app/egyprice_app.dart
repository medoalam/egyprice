import 'package:flutter/material.dart';

import '../features/home/home_page.dart';

class EgyPriceApp extends StatelessWidget {
  const EgyPriceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EgyPrice',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.teal,
      ),
      home: const HomePage(),
    );
  }
}
