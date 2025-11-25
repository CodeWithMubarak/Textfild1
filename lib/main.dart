import 'package:flutter/material.dart';

import 'SecondPage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: FirstPage(),
    );
  }
}

class FirstPage extends StatefulWidget {
  @override
  _FirstPageState createState() => _FirstPageState();
}

class _FirstPageState extends State<FirstPage> {
  TextEditingController text1Controller = TextEditingController();
  TextEditingController text2Controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: text1Controller,
              decoration: InputDecoration(labelText: "الحقل الأول"),
            ),
            SizedBox(height: 10),
            TextField(
              controller: text2Controller,
              decoration: InputDecoration(labelText: "الحقل الثاني"),
            ),
            SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                setState(() {
                  text2Controller.text = text1Controller.text;
                });
              },
              child: Text("نسخ النص للحقل الثاني"),
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        SecondPage(data: text1Controller.text),
                  ),
                );
              },
              child: Text("الانتقال لصفحة أخرى مع تمرير البيانات"),
            ),
          ],
        ),
      ),
    );
  }
}