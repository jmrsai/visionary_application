import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:visionary_app/models/user_profile.dart';
import 'package:visionary_app/utils/svg_assets.dart';

class LeaSymbolsTestScreen extends StatefulWidget {
  final UserProfile profile;
  const LeaSymbolsTestScreen({required this.profile});

  @override
  _LeaSymbolsTestScreenState createState() => _LeaSymbolsTestScreenState();
}

class _LeaSymbolsTestScreenState extends State<LeaSymbolsTestScreen> {
  int currentLevel = 1;
  int score = 0;
  String? currentSymbol;
  List<String> options = [];
  List<String> allSymbols = ['apple', 'house', 'circle', 'square'];
  Map<String, double> symbolSizes = {
    'level1': 100.0,
    'level2': 80.0,
    'level3': 60.0,
    'level4': 40.0,
    'level5': 20.0,
  };

  @override
  void initState() {
    super.initState();
    _startNewLevel();
  }

  void _startNewLevel() {
    setState(() {
      allSymbols.shuffle();
      currentSymbol = allSymbols.first;
      options = [currentSymbol!, allSymbols[1], allSymbols[2]];
      options.shuffle();
    });
  }

  void _checkAnswer(String selectedSymbol) {
    if (selectedSymbol == currentSymbol) {
      setState(() {
        score += currentLevel * 10;
        if (currentLevel < 5) {
          currentLevel++;
          _startNewLevel();
        } else {
          _showResults();
        }
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Try again! Look carefully.')),
      );
    }
  }

  void _showResults() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Test Complete!'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Final Score: $score'),
            Text('Visual Acuity: ${_calculateAcuity()}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: Text('Done'),
          ),
        ],
      ),
    );
  }

  String _calculateAcuity() {
    const baseAcuity = 20.0;
    final acuity = baseAcuity / (1 + (score / 500));
    return '20/${acuity.toStringAsFixed(1)}';
  }

  @override
  Widget build(BuildContext context) {
    final size = symbolSizes['level$currentLevel'] ?? 80.0;

    return Scaffold(
      appBar: AppBar(
        title: Text('LEA Symbols Test'),
        backgroundColor: Colors.blue.shade700,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Level $currentLevel/5', style: TextStyle(fontSize: 20)),
          SizedBox(height: 20),
          Text('What do you see?', style: TextStyle(fontSize: 18)),
          SizedBox(height: 30),
          
          if (currentSymbol != null)
            SvgPicture.asset(
              SvgAssets.leaSymbols[currentSymbol]!,
              width: size,
              height: size,
            ),
          
          SizedBox(height: 40),
          Wrap(
            spacing: 20,
            children: options.map((symbol) => ElevatedButton(
              onPressed: () => _checkAnswer(symbol),
              child: Text(symbol.toUpperCase()),
            )).toList(),
          ),
          
          SizedBox(height: 20),
          Text('Score: $score', style: TextStyle(fontSize: 18)),
        ],
      ),
    );
  }
}
