import 'dart:async';
import 'package:flutter/material.dart';

class Kidrunning extends StatefulWidget {
  const Kidrunning({super.key});

  @override
  State<Kidrunning> createState() => _KidrunningState();
}

class _KidrunningState extends State<Kidrunning> {
  Alignment position = Alignment.center;
  Timer? timer;

  void startMoving(double dx, double dy) {
    timer?.cancel();

    timer = Timer.periodic(const Duration(milliseconds: 100), (_) {
      setState(() {
        position = Alignment(
          (position.x + dx).clamp(-1.0, 1.0),
          (position.y + dy).clamp(-1.0, 1.0),
        );
      });
    });
  }

  void stopMoving() {
    timer?.cancel();
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Kid Running")),
      body: Column(
        children: [
          const SizedBox(height: 20),
          Container(
            height: 300,
            width: 300,

            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(
                  'assets/image/crystal-clear-sea-water-bay-600nw-2287500011.jpg',
                ),
                fit: BoxFit.fill,
              ),
              border: Border.all(color: Colors.black),
            ),
            child: AnimatedAlign(
              alignment: position,
              duration: const Duration(milliseconds: 100),
              child: Icon(
                Icons.sailing,
                color: Colors.black,
                size: 40,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () => startMoving(0, -0.05),
            child: const Icon(Icons.arrow_drop_up, size: 30),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              ElevatedButton(
                onPressed: () => startMoving(-0.05, 0),
                child: const Icon(Icons.arrow_left, size: 30),
              ),
              ElevatedButton(
                onPressed: () => startMoving(0.05, 0),
                child: const Icon(Icons.arrow_right, size: 30),
              ),
            ],
          ),
          ElevatedButton(
            onPressed: () => startMoving(0, 0.05),
            child: const Icon(Icons.arrow_drop_down, size: 30),
          ),
          const SizedBox(height: 10),
          ElevatedButton(onPressed: stopMoving, child: const Text("STOP")),
        ],
      ),
    );
  }
}
