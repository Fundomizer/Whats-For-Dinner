import 'package:flutter/material.dart';
import 'package:whatsfordinner/widgets/top_bar.dart';

class CookbookScreen extends StatefulWidget {
  const CookbookScreen({super.key});

  @override
  State<StatefulWidget> createState() => _CooksookScreenState();
}

class _CooksookScreenState extends State<CookbookScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TopBar(titleText: "Cook book"),
      body: Column(children: [

        ],
      ),
    );
  }
}
