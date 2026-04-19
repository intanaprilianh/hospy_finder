import 'package:flutter/material.dart';

void main() {
  runApp(const MediGosby());
}

class MediGosby extends StatelessWidget {
  const MediGosby({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.orange,
          elevation: 0,
          centerTitle: true,
          title: const Text('M E D I G O S B Y'),
          leading: IconButton(onPressed: () {
            // open menu
          }, icon: Icon(Icons.menu)),
          actions: [
            IconButton(onPressed: () {
              // open search
            }, icon: Icon(Icons.search)),
          ],
        ),
      ),
    );
  }
}