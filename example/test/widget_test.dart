import 'package:flutter/material.dart';
import 'package:flutter_magicasakura/flutter_magicasakura.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:example/main.dart';

void main() {
  testWidgets('Theme change test', (WidgetTester tester) async {
    final controller = SakuraController(
      SakuraTheme(
        primaryColor: Colors.pink,
        backgroundColor: Colors.white,
        textColor: Colors.black,
      ),
    );

    await tester.pumpWidget(
      SakuraManager(controller: controller, child: MyApp(controller)),
    );

    expect(find.text("Hello Sakura Theme"), findsOneWidget);
  });
}
