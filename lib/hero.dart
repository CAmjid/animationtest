import 'package:animationtest/nextscreen.dart';
import 'package:flutter/material.dart';

class Herotest extends StatelessWidget {
  const Herotest({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => Nextscreen()),
            );
          },
          child: Hero(tag: 'profile', child: CircleAvatar(radius: 50)),
        ),
      ),
    );
  }
}
