import 'package:flutter/material.dart';

class Fade extends StatefulWidget {
  const Fade({super.key});

  @override
  State<Fade> createState() => _FadeState();
}

class _FadeState extends State<Fade>
    with SingleTickerProviderStateMixin {
  late AnimationController animationController;
  late Animation<double> animation;

  @override
  void initState() {
    super.initState();
    animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    );
    animation = Tween<double>(
      begin: 0.0, 
      end: 1.0,   
    ).animate(animationController);

    animationController.repeat(reverse: true); 
  }

  @override
  void dispose() {
    animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: FadeTransition(
          opacity: animation, 
          child: Container(
            height: 100,
            width: 100,
            color: Colors.green,
          ),
        ),
      ),
    );
  }
}