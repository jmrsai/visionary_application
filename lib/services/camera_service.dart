import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart';
import 'package:google_ml_kit/google_ml_kit.dart';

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
    } catch (e) {
      print('Camera initialization error: $e');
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
          inputImageData: InputImageData(
            size: Size(image.width.toDouble(), image.height.toDouble()),
            imageRotation: InputImageRotation.rotation0deg,
            planeData: image.planes.map((plane) => InputImagePlaneMetadata(
              bytesPerRow: plane.bytesPerRow,
              height: plane.height,
              width: plane.width,
            )).toList(),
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
                 DateTime.now().difference(_lastBlinkTime!) > Duration(milliseconds: 200))) {
              _blinkCount++;
              _lastBlinkTime = DateTime.now();
              notifyListeners();
            }
          }
        }
      } catch (e) {
        print('Face detection error: $e');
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
