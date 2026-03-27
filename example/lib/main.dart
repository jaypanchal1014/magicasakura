import 'package:flutter/material.dart';
import 'package:flutter_magicasakura/flutter_magicasakura.dart';

void main() {
  final controller = SakuraController(
    SakuraTheme(
      primaryColor: Colors.pink,
      backgroundColor: Colors.white,
      textColor: Colors.black,
    ),
  );

  runApp(SakuraManager(controller: controller, child: MyApp(controller)));
}

class MyApp extends StatelessWidget {
  final SakuraController controller;

  const MyApp(this.controller, {super.key});

  @override
  Widget build(BuildContext context) {
    final theme = SakuraManager.of(context).theme;

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(controller),
      theme: ThemeData(primaryColor: theme.primaryColor),
    );
  }
}

class HomePage extends StatelessWidget {
  final SakuraController controller;

  const HomePage(this.controller, {super.key});

  @override
  Widget build(BuildContext context) {
    final theme = SakuraManager.of(context).theme;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Magica Sakura Flutter",
          style: TextStyle(color: theme.textColor),
        ),
        backgroundColor: theme.primaryColor,
        iconTheme: IconThemeData(color: theme.textColor),
      ),

      body: Container(
        color: theme.backgroundColor,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 20),

            SakuraText("Dynamic Theme Demo", size: 24),

            const SizedBox(height: 30),

            Wrap(
              spacing: 10,
              children: [
                ElevatedButton(
                  onPressed: () {
                    controller.changeTheme(
                      SakuraTheme(
                        primaryColor: Colors.pink,
                        backgroundColor: Colors.white,
                        textColor: Colors.black,
                      ),
                    );
                  },
                  child: const Text("Pink"),
                ),

                ElevatedButton(
                  onPressed: () {
                    controller.changeTheme(
                      SakuraTheme(
                        primaryColor: Colors.blue,
                        backgroundColor: Colors.white,
                        textColor: Colors.black,
                      ),
                    );
                  },
                  child: const Text("Blue"),
                ),

                ElevatedButton(
                  onPressed: () {
                    controller.changeTheme(
                      SakuraTheme(
                        primaryColor: Colors.green,
                        backgroundColor: Colors.white,
                        textColor: Colors.black,
                      ),
                    );
                  },
                  child: const Text("Green"),
                ),

                ElevatedButton(
                  onPressed: () {
                    controller.changeTheme(
                      SakuraTheme(
                        primaryColor: Colors.black,
                        backgroundColor: Colors.black,
                        textColor: Colors.white,
                      ),
                    );
                  },
                  child: const Text("Dark"),
                ),
              ],
            ),

            const SizedBox(height: 40),

            Container(
              padding: const EdgeInsets.all(20),
              margin: const EdgeInsets.all(20),
              color: theme.primaryColor.withOpacity(0.2),
              child: SakuraText("This container also follows theme", size: 18),
            ),
          ],
        ),
      ),
    );
  }
}
