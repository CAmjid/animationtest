// import 'package:animationtest/explicirt.dart';
// import 'package:animationtest/explicirt.dart';
// import 'package:animationtest/scale.dart';
import 'package:animationtest/kidrunning.dart';
// import 'package:animationtest/pagebuilder.dart';
// import 'package:animationtest/rotate%20.dart';
// import 'package:animationtest/scale.dart';
// import 'package:animationtest/slide.dart';
// import 'package:animationtest/hero.dart';
// import 'package:animationtest/nextscreen.dart';
// import 'package:animationtest/test.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: Kidrunning(),
    );
  }
}
