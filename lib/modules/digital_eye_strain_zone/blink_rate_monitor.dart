import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:visionary_app/services/camera_service.dart';
import 'package:camera/camera.dart';

class BlinkRateMonitorScreen extends StatefulWidget {
  const BlinkRateMonitorScreen({super.key});

  @override
  _BlinkRateMonitorScreenState createState() => _BlinkRateMonitorScreenState();
}

class _BlinkRateMonitorScreenState extends State<BlinkRateMonitorScreen> {
  Duration monitoringDuration = Duration.zero;
  late DateTime startTime;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final cameraService = Provider.of<CameraService>(context, listen: false);
      cameraService.initializeCamera();
    });
  }

  @override
  Widget build(BuildContext context) {
    final cameraService = Provider.of<CameraService>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Blink Rate Monitor'),
        backgroundColor: Colors.purple.shade700,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (cameraService.controller != null && cameraService.controller!.value.isInitialized)
            Expanded(
              child: AspectRatio(
                aspectRatio: cameraService.controller!.value.aspectRatio,
                child: CameraPreview(cameraService.controller!),
              ),
            ),
          
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Text(
                  'Blink Count: ${cameraService.blinkCount}',
                  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                Text(
                  'Monitoring: ${monitoringDuration.inSeconds}s',
                  style: const TextStyle(fontSize: 18),
                ),
                const SizedBox(height: 20),
                
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton(
                      onPressed: cameraService.isMonitoring ? null : () {
                        cameraService.startBlinkMonitoring();
                        startTime = DateTime.now();
                        _startTimer();
                      },
                      child: const Text('Start'),
                    ),
                    ElevatedButton(
                      onPressed: cameraService.isMonitoring ? () {
                        cameraService.stopBlinkMonitoring();
                        _calculateResults();
                      } : null,
                      child: const Text('Stop'),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        cameraService.resetBlinkCount();
                        monitoringDuration = Duration.zero;
                      },
                      child: const Text('Reset'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _startTimer() {
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted && Provider.of<CameraService>(context, listen: false).isMonitoring) {
        setState(() {
          monitoringDuration = DateTime.now().difference(startTime);
        });
        _startTimer();
      }
    });
  }

  void _calculateResults() {
    final cameraService = Provider.of<CameraService>(context, listen: false);
    final blinkRate = monitoringDuration.inSeconds > 0 
        ? cameraService.blinkCount / (monitoringDuration.inSeconds / 60)
        : 0;
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Results'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Total Blinks: ${cameraService.blinkCount}'),
            Text('Duration: ${monitoringDuration.inSeconds} seconds'),
            Text('Blink Rate: ${blinkRate.toStringAsFixed(1)} blinks/minute'),
            const SizedBox(height: 10),
            Text(
              blinkRate >= 15 ? 'Good blink rate! 👍' : 'Try to blink more often!',
              style: TextStyle(
                color: blinkRate >= 15 ? Colors.green : Colors.orange,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}
