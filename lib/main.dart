import 'package:flutter/material.dart';
import 'fashion_input_screen.dart';
import 'fashion_result_screen.dart';

void main() {
  runApp(const FashionStoreApp());
}

class FashionStoreApp extends StatelessWidget {
  const FashionStoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Fashion Store",
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const FashionInputScreen(),
        '/details': (context) => const FashionResultScreen(),
      },
    );
  }
}
