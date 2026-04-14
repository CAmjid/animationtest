import 'package:flutter/material.dart';
import 'nextscreen.dart';

class Pagebuilder extends StatefulWidget {
  const Pagebuilder({super.key});

  @override
  State<Pagebuilder> createState() => _PagebuilderState();
}

class _PagebuilderState extends State<Pagebuilder> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              PageRouteBuilder(
                transitionDuration: const Duration(seconds: 1),

                pageBuilder: (context, animation, secondaryAnimation) =>
                    const Nextscreen(),

                transitionsBuilder:
                    (context, animation, secondaryAnimation, child) {
                      const begin = Offset(1, 0);
                      const end = Offset.zero;
                      final tween = Tween(begin: begin, end: end);
                      final curvedAnimation = CurvedAnimation(
                        parent: animation,
                        curve: Curves.easeInOut,
                      );

                      return SlideTransition(
                        position: tween.animate(curvedAnimation),
                        child: child,
                      );
                    },
              ),
            );
          },
          child: const Text('Tap Me', style: TextStyle(fontSize: 20)),
        ),
      ),
    );
  }
}
