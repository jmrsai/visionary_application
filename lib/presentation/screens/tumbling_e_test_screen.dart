import 'dart:math';

import 'package:flutter/material.dart';

class TumblingETestScreen extends StatefulWidget {
  const TumblingETestScreen({super.key});

  @override
  State<TumblingETestScreen> createState() => _TumblingETestScreenState();
}

class _TumblingETestScreenState extends State<TumblingETestScreen> {
  final List<String> _orientations = ['up', 'right', 'down', 'left'];
  final List<double> _sizes = [100.0, 80.0, 60.0, 40.0, 20.0];
  int _level = 0;
  String _currentOrientation = '';

  @override
  void initState() {
    super.initState();
    _nextLevel();
  }

  void _nextLevel() {
    if (_level < _sizes.length) {
      setState(() {
        _currentOrientation = _orientations[Random().nextInt(4)];
      });
    }
  }

  void _checkAnswer(String answer) {
    if (answer == _currentOrientation) {
      setState(() {
        _level++;
        _nextLevel();
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Incorrect. Try again!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tumbling E Test')),
      body: _level >= _sizes.length
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Test Complete!', style: Theme.of(context).textTheme.headlineMedium),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        _level = 0;
                        _nextLevel();
                      });
                    },
                    child: const Text('Restart'),
                  ),
                ],
              ),
            )
          : Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Level ${_level + 1}', style: Theme.of(context).textTheme.headlineSmall),
                const SizedBox(height: 20),
                Transform.rotate(
                  angle: _getRotationAngle(_currentOrientation),
                  child: Text(
                    'E',
                    style: TextStyle(fontSize: _sizes[_level], fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 40),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    IconButton(icon: const Icon(Icons.arrow_upward), onPressed: () => _checkAnswer('up')),
                    IconButton(icon: const Icon(Icons.arrow_forward), onPressed: () => _checkAnswer('right')),
                    IconButton(icon: const Icon(Icons.arrow_downward), onPressed: () => _checkAnswer('down')),
                    IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => _checkAnswer('left')),
                  ],
                )
              ],
            ),
    );
  }

  double _getRotationAngle(String orientation) {
    switch (orientation) {
      case 'up':
        return 0;
      case 'right':
        return pi / 2;
      case 'down':
        return pi;
      case 'left':
        return 3 * pi / 2;
      default:
        return 0;
    }
  }
}
