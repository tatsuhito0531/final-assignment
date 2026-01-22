import 'package:flutter/material.dart';
import 'pages/random.dart';
import 'pages/probability.dart';

void main() {
  runApp(MaterialApp(title: "rate", home: Home()));
}

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("ホーム")),
      body: Center(
        child: Column(
          children: [
            const Text("機能を選んでください", style: TextStyle(fontSize: 24)),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(width: 20),
                ElevatedButton(
                  child: const Text("乱数"),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const RandomPage()),
                    );
                  },
                ),
                ElevatedButton(
                  child: const Text("確率"),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const ProbabilityPage(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
