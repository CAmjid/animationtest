import 'package:flutter/material.dart';

class Test extends StatefulWidget {
  const Test({super.key});

  @override
  State<Test> createState() => _TestState();
}

class _TestState extends State<Test> {
  bool isbig = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: AnimatedContainer(
              color: Colors.amber,
              duration: Duration(seconds: 3),
              height: isbig ? 200 : 100,
              width: isbig ? 100 : 200,
            ),
          ),

          ElevatedButton(
            onPressed: () {
              setState(() {
                isbig = !isbig;
              });
            },
            child: Text('test'),
          ),
        ],
      ),
    );
  }
}
