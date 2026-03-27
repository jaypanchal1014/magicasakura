import 'package:flutter/material.dart';
import 'package:flutter_magicasakura/src/manager/manger.dart';

class SakuraText extends StatelessWidget {

  final String text;
  final double size;

  const SakuraText(
    this.text, {
    this.size = 16,
    super.key,
  });

  @override
  Widget build(BuildContext context) {

    final theme = SakuraManager.of(context).theme;

    return Text(
      text,
      style: TextStyle(
        color: theme.textColor,
        fontSize: size,
      ),
    );
  }
}