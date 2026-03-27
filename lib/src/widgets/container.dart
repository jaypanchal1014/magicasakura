import 'package:flutter/material.dart';
import 'package:flutter_magicasakura/src/manager/manger.dart';

class SakuraContainer extends StatelessWidget {

  final Widget child;

  const SakuraContainer({
    required this.child,
    super.key,
  });

  @override
  Widget build(BuildContext context) {

    final theme = SakuraManager.of(context).theme;

    return Container(
      color: theme.backgroundColor,
      child: child,
    );
  }
}