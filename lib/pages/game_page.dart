
import 'dart:math';
import 'package:flutter/material.dart';
import 'result_page.dart';

class GamePage extends StatefulWidget {
  const GamePage({super.key});

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  final Random random = Random();

  int number1 = 0;
  int number2 = 0;

  int correct = 0;
  int incorrect = 0;
  int round = 0;

  @override
  void initState() {
    super.initState();
    generateNumbers();
  }

  void generateNumbers() {
    number1 = random.nextInt(100) + 1;
    number2 = random.nextInt(100) + 1;

    while (number1 == number2) {
      number2 = random.nextInt(100) + 1;
    }
  }

  void checkAnswer(int selectedNumber) {
    setState(() {
      if (selectedNumber == max(number1, number2)) {
        correct++;
      } else {
        incorrect++;
      }

      round++;
    });

    if (round == 10) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => ResultPage(
            correct: correct,
            incorrect: incorrect,
          ),
        ),
      );
    } else {
      setState(() {
        generateNumbers();
      });
    }
  }

  Widget numberBox(int number) {
    return Expanded(
      child: GestureDetector(
        onTap: () => checkAnswer(number),

        child: Container(
          height: 150,
          decoration: BoxDecoration(
            color: Colors.blue.shade100,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(
              color: Colors.blue,
              width: 2,
            ),
          ),

          child: Center(
            child: Text(
              '$number',
              style: const TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Number Generator'),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Text(
              'Round: $round / 10',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 40),

            Row(
              children: [
                numberBox(number1),

                const SizedBox(width: 15),

                numberBox(number2),
              ],
            ),

            const SizedBox(height: 40),

            const Text(
              'Result',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            Text(
              'Correct: $correct',
              style: const TextStyle(
                fontSize: 20,
                color: Colors.green,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              'Incorrect: $incorrect',
              style: const TextStyle(
                fontSize: 20,
                color: Colors.red,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
