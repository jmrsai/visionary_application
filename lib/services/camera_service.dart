import 'dart:developer' as developer;
import 'package:camera/camera.dart';
import 'package:google_ml_kit/google_ml_kit.dart';
import 'package:flutter/material.dart';

class CameraService with ChangeNotifier {
  CameraController? _controller;
  bool _isCameraInitialized = false;
  bool _isMonitoring = false;
  int _blinkCount = 0;
  DateTime? _lastBlinkTime;

  CameraController? get controller => _controller;
  bool get isMonitoring => _isMonitoring;
  int get blinkCount => _blinkCount;

  Future<void> initializeCamera() async {
    try {
      final cameras = await availableCameras();
      _controller = CameraController(cameras.first, ResolutionPreset.medium);
      await _controller!.initialize();
      _isCameraInitialized = true;
      notifyListeners();
    } catch (e, s) {
      developer.log('Camera initialization error', name: 'com.visionary.camera', error: e, stackTrace: s);
    }
  }

  Future<void> startBlinkMonitoring() async {
    if (!_isCameraInitialized) return;
    
    _isMonitoring = true;
    _blinkCount = 0;
    _lastBlinkTime = DateTime.now();
    notifyListeners();

    final faceDetector = GoogleMlKit.vision.faceDetector();
    
    _controller!.startImageStream((image) async {
      try {
        final inputImage = InputImage.fromBytes(
          bytes: image.planes[0].bytes,
          metadata: InputImageMetadata(
            size: Size(image.width.toDouble(), image.height.toDouble()),
            rotation: InputImageRotation.rotation0deg,
            format: InputImageFormat.nv21,
            bytesPerRow: image.planes[0].bytesPerRow
          ),
        );

        final faces = await faceDetector.processImage(inputImage);
        
        for (final face in faces) {
          if (face.leftEyeOpenProbability != null && 
              face.rightEyeOpenProbability != null) {
            final bothEyesClosed = face.leftEyeOpenProbability! < 0.3 && 
                                  face.rightEyeOpenProbability! < 0.3;
            
            if (bothEyesClosed && 
                (_lastBlinkTime == null || 
                 DateTime.now().difference(_lastBlinkTime!) > const Duration(milliseconds: 200))) {
              _blinkCount++;
              _lastBlinkTime = DateTime.now();
              notifyListeners();
            }
          }
        }
      } catch (e, s) {
        developer.log('Face detection error', name: 'com.visionary.camera', error: e, stackTrace: s);
      }
    });
  }

  void stopBlinkMonitoring() {
    _isMonitoring = false;
    _controller?.stopImageStream();
    notifyListeners();
  }

  void resetBlinkCount() {
    _blinkCount = 0;
    notifyListeners();
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }
}
