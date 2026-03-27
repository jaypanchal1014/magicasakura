import 'package:flutter/material.dart';
import 'package:flutter_magicasakura/src/core/controller.dart';

class SakuraManager extends InheritedNotifier<SakuraController> {

  const SakuraManager({
    super.key,
    required SakuraController controller,
    required Widget child,
  }) : super(notifier: controller, child: child);

  static SakuraController of(BuildContext context) {
    final SakuraManager? result =
        context.dependOnInheritedWidgetOfExactType<SakuraManager>();
    return result!.notifier!;
  }
}