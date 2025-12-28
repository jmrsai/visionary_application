import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:visionary_app/services/ml_service.dart';

class MLScreen extends StatefulWidget {
  const MLScreen({super.key});

  @override
  State<MLScreen> createState() => _MLScreenState();
}

class _MLScreenState extends State<MLScreen> {
  final MLService _mlService = MLService();
  File? _image;
  String? _prediction;

  @override
  void initState() {
    super.initState();
    _mlService.loadModel();
  }

  @override
  void dispose() {
    _mlService.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
        _prediction = null;
      });
    }
  }

  Future<void> _runPrediction() async {
    if (_image != null) {
      final prediction = await _mlService.predictImage(_image!);
      setState(() {
        _prediction = prediction;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AI Eye Disease Detection')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (_image != null)
              Image.file(_image!, height: 200)
            else
              const Text('No image selected.'),
            const SizedBox(height: 20),
            if (_prediction != null)
              Text('Prediction: $_prediction', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: _pickImage, child: const Text('Pick Image')),
            const SizedBox(height: 10),
            ElevatedButton(onPressed: _runPrediction, child: const Text('Run Prediction')),
          ],
        ),
      ),
    );
  }
}
