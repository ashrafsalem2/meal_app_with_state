import 'package:flutter/material.dart';
import 'package:meals_app/common/constants.dart';
import 'package:meals_app/screens/tap/taps_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: kContsants.ktheme,
      home: TapsScreen(),
    );
  }
}
