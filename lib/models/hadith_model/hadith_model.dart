import 'package:flutter/services.dart';

class Hadith {
  final String title;
  final String body;

  const Hadith({required this.title, required this.body});

  static Future<Hadith> load(int index) async {
    final content = await rootBundle.loadString('assets/hadeeth/h$index.txt');
    final lines = content.trim().split('\n');

    return Hadith(
      title: lines.first.trim(),
      body: lines.skip(1).join('\n').trim(),
    );
  }
}
