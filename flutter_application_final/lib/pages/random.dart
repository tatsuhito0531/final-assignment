import 'dart:math';
import 'package:flutter/material.dart';

class RandomPage extends StatefulWidget {
  const RandomPage({super.key});

  @override
  State<RandomPage> createState() => RandomPageState();
}

class RandomPageState extends State<RandomPage> {
  int? result;
  final TextEditingController maxController = TextEditingController();

  void generateRandom() {
    setState(() {
      int max = int.tryParse(maxController.text) ?? 1;
      if (max < 1) max = 1;
      result = Random().nextInt(max) + 1;
    });
  }

  @override
  void dispose() {
    maxController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("乱数生成")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("最大値を入力してください"),
            const SizedBox(height: 10),
            SizedBox(
              width: 120,
              child: TextField(
                controller: maxController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: "最大値"),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: generateRandom,
              child: const Text("乱数生成"),
            ),
            const SizedBox(height: 20),
            Text(
              result == null ? "まだ生成していません" : "結果：$result",
              style: const TextStyle(fontSize: 24),
            ),
          ],
        ),
      ),
    );
  }
}
