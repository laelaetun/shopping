import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AnotherPage extends StatefulWidget {
  const AnotherPage({super.key});

  @override
  State<AnotherPage> createState() => _AnotherPageState();
}

class _AnotherPageState extends State<AnotherPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Another Page"),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body: Center(
        child: Container(
          color: Colors.amber,
          child: ElevatedButton.icon(
            onPressed: () {
              context.go('/next');
            },
            label: Text("another"),
          ),
        ),
      ),
    );
  }
}
