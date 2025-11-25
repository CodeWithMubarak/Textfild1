import 'package:flutter/material.dart';

class SecondPage extends StatelessWidget {
  final String data;

  const SecondPage({required this.data, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("الصفحة الثانية")),
      body: Center(
        child: Text(
          "القيمة الممرّرة هي: $data",
          style: TextStyle(fontSize: 22),
        ),
      ),
    );
  }
}