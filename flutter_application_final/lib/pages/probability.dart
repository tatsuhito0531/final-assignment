import 'dart:math';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ProbabilityPage extends StatefulWidget {
  const ProbabilityPage({super.key});

  @override
  State<ProbabilityPage> createState() => _ProbabilityPageState();
}

class _ProbabilityPageState extends State<ProbabilityPage> {
  bool untilHitMode = true; 
  final TextEditingController probController = TextEditingController();
  final TextEditingController countController = TextEditingController();
  String result = "";

  void simulate() {
    double p = double.tryParse(probController.text) ?? 0.0;
    if (p <= 0 || p > 1) {
      setState(() => result = "確率は0より大きく1以下で入力");
      return;
    }

    final rnd = Random();

    if (untilHitMode) {
      int count = 0;
      while (true) {
        count++;
        if (rnd.nextDouble() < p) break;
      }
      setState(() => result = "起こるまでの回数：$count 回");
    } else {
      int n = int.tryParse(countController.text) ?? 1;
      if (n < 1) n = 1;
      double prob = 1 - pow(1 - p, n).toDouble();
      setState(() => result = "指定回数以内に起こる確率：約 ${(prob * 100).toStringAsFixed(2)} %");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("確率シミュレーション")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text("事象が起こる確率 (0〜1)"),
          SizedBox(
            width: 150,
            child: TextField(
              controller: probController,
              keyboardType: TextInputType.number,
            ),
          ),
          const SizedBox(height: 20),

          MergeSemantics(
            child: CupertinoListTile(
              title: const Text('出るまで回すモード'),
              trailing: CupertinoSwitch(
                value: untilHitMode,
                onChanged: (bool value) {
                  setState(() {
                    untilHitMode = value;
                  });
                },
              ),
              onTap: () {
                setState(() {
                  untilHitMode = !untilHitMode;
                });
              },
            ),
          ),

          if (!untilHitMode) ...[
            const SizedBox(height: 10),
            const Text("試行回数"),
            SizedBox(
              width: 150,
              child: TextField(
                controller: countController,
                keyboardType: TextInputType.number,
              ),
            ),
          ],

          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: simulate,
            child: const Text("結果を表示"),
          ),
          const SizedBox(height: 20),
          Text(result, style: const TextStyle(fontSize: 20)),
        ],
      ),
    );
  }
}
