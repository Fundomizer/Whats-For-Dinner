import 'package:flutter/material.dart';
import 'package:whatsfordinner/widgets/top_bar.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TopBar(titleText: "Home"),
      body: Column(children: [Text("Home screen")]),
    );
  }
}
