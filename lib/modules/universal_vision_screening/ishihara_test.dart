import 'package:flutter/material.dart';

class IshiharaTestScreen extends StatefulWidget {
  const IshiharaTestScreen({super.key});

  @override
  _IshiharaTestScreenState createState() => _IshiharaTestScreenState();
}

class _IshiharaTestScreenState extends State<IshiharaTestScreen> {
  int currentPlate = 1;
  int correctAnswers = 0;
  final Map<int, String> plates = {
    1: '12', 2: '8', 3: '29', 4: '5', 5: '3', 
    6: '15', 7: '74', 8: '6', 9: '45', 10: '5',
  };
  final TextEditingController _controller = TextEditingController();

  void _checkAnswer() {
    final userAnswer = _controller.text.trim();
    if (userAnswer == plates[currentPlate]) {
      setState(() {
        correctAnswers++;
      });
    }
    _nextPlate();
  }

  void _nextPlate() {
    setState(() {
      if (currentPlate < plates.length) {
        currentPlate++;
        _controller.clear();
      } else {
        _showResults();
      }
    });
  }

  void _showResults() {
    String resultText;
    if (correctAnswers >= 9) {
      resultText = 'Normal color vision.';
    } else if (correctAnswers >= 5) {
      resultText = 'Possible color deficiency. Further testing recommended.';
    } else {
      resultText = 'Strong indication of color deficiency. See an optometrist.';
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Test Complete'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('You correctly identified $correctAnswers out of ${plates.length} plates.'),
            const SizedBox(height: 10),
            Text(resultText, textAlign: TextAlign.center),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ishihara Color Vision Test'),
        backgroundColor: Colors.red.shade700,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Plate $currentPlate of ${plates.length}', style: const TextStyle(fontSize: 20)),
            const SizedBox(height: 20),
            Image.asset('assets/ishihara_plates/$currentPlate.jpg', height: 250),
            const SizedBox(height: 30),
            TextField(
              controller: _controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Enter the number you see',
                border: OutlineInputBorder(),
              ),
              onSubmitted: (_) => _checkAnswer(),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _checkAnswer,
              child: const Text('Submit'),
            ),
          ],
        ),
      ),
    );
  }
}
