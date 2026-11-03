
import 'package:flutter/material.dart';
import 'Chuong1Toan.dart';

class Chuong2Toan extends StatefulWidget {
  const Chuong2Toan({super.key});

  @override
  Chuong2ToanState createState() => Chuong2ToanState();
}

class Chuong2ToanState extends State<Chuong2Toan> {
  @override
  Widget build(BuildContext context) {
    return const OnTapChapterTopics(chapterIndex: 1);
  }
}
