import 'package:flutter/material.dart';

class Explicirt extends StatefulWidget {
  const Explicirt({super.key});

  @override
  State<Explicirt> createState() => _ExplicirtState();
}

class _ExplicirtState extends State<Explicirt>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;
  late Animation<Alignment> animation;

  @override
  void initState() {
    super.initState();
    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    // animation = Tween<double>(begin: 100, end: 200).animate(controller);
    animation = Tween<Alignment>(
      begin: Alignment.bottomRight,
      end: Alignment.bottomLeft,

    ).animate(controller);

    controller.repeat(reverse: true);
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: AnimatedBuilder(
          animation: controller,
          builder: (context, child) {
            return Align(
              alignment: animation.value,
              child: Container(height: 100, width: 100, color: Colors.blue),
            );
          },
        ),
      ),
    );
  }
}
