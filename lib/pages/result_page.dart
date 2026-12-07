
import 'package:flutter/material.dart';
import 'home_page.dart';
import 'game_page.dart';

class ResultPage extends StatelessWidget {
  final int correct;
  final int incorrect;

  const ResultPage({
    super.key,
    required this.correct,
    required this.incorrect,
  });

  @override
  Widget build(BuildContext context) {
    bool won = correct >= 5;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Game Result'),
        centerTitle: true,
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Text(
              won ? 'YOU WIN!' : 'YOU LOSE!',
              style: TextStyle(
                fontSize: 35,
                fontWeight: FontWeight.bold,
                color: won ? Colors.green : Colors.red,
              ),
            ),

            const SizedBox(height: 30),

            Text(
              'Correct: $correct',
              style: const TextStyle(
                fontSize: 22,
                color: Colors.green,
              ),
            ),

            const SizedBox(height: 15),

            Text(
              'Incorrect: $incorrect',
              style: const TextStyle(
                fontSize: 22,
                color: Colors.red,
              ),
            ),

            const SizedBox(height: 40),

            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const GamePage(),
                  ),
                );
              },
              child: const Text('Play Again'),
            ),

            const SizedBox(height: 10),

            TextButton(
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const HomePage(),
                  ),
                  (route) => false,
                );
              },
              child: const Text('Back to Home'),
            ),
          ],
        ),
      ),
    );
  }
}
