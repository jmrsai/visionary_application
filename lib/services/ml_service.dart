import 'dart:developer' as developer;
import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/services.dart';
import 'package:image/image.dart' as img;
import 'package:tflite_flutter/tflite_flutter.dart';

class MLService {
  late Interpreter _interpreter;
  final _modelFile = 'assets/models/eye_disease_model.tflite';

  Future<void> loadModel() async {
    try {
      _interpreter = await Interpreter.fromAsset(_modelFile);
    } on PlatformException catch (e, s) {
      developer.log('Failed to load model.', name: 'com.visionary.ml', error: e, stackTrace: s);
    }
  }

  Future<String> predictImage(File imageFile) async {
    final imageBytes = await imageFile.readAsBytes();
    final image = img.decodeImage(imageBytes);

    if (image == null) return 'Could not decode image';

    // Resize the image to the size required by the model (e.g., 224x224)
    final resizedImage = img.copyResize(image, width: 224, height: 224);

    // Convert the image to a byte buffer
    final input = _imageToByteList(resizedImage);

    // Define the output tensor
    var output = List.generate(1, (i) => List.filled(5, 0.0));

    // Run inference
    _interpreter.run(input, output);

    // Process the output
    final result = _processOutput(output);

    return result;
  }

  Uint8List _imageToByteList(img.Image image) {
    var buffer = Float32List(1 * 224 * 224 * 3);
    var bufferIndex = 0;
    for (var y = 0; y < image.height; y++) {
      for (var x = 0; x < image.width; x++) {
        var pixel = image.getPixel(x, y);
        buffer[bufferIndex++] = img.getRed(pixel) / 255.0;
        buffer[bufferIndex++] = img.getGreen(pixel) / 255.0;
        buffer[bufferIndex++] = img.getBlue(pixel) / 255.0;
      }
    }
    return buffer.buffer.asUint8List();
  }

  String _processOutput(List<List<double>> output) {
    // This depends on how your model is trained.
    // Let's assume it returns probabilities for 5 classes:
    // [Normal, Glaucoma, Cataract, Diabetic Retinopathy, Macular Degeneration]
    final classNames = [
      'Normal',
      'Glaucoma',
      'Cataract',
      'Diabetic Retinopathy',
      'Macular Degeneration'
    ];

    double maxProb = 0;
    int maxIndex = -1;

    for (int i = 0; i < output[0].length; i++) {
      if (output[0][i] > maxProb) {
        maxProb = output[0][i];
        maxIndex = i;
      }
    }

    if (maxIndex != -1) {
      return classNames[maxIndex];
    } else {
      return 'Unknown';
    }
  }

  void dispose() {
    _interpreter.close();
  }
}
