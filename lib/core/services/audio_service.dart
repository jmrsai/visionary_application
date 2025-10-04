import 'package:audioplayers/audioplayers.dart';

class AudioService {
  final AudioPlayer _audioPlayer = AudioPlayer();

  Future<void> playSuccessSound() async {
    await _audioPlayer.play(AssetSource('audio/success.ogg'));
  }

  Future<void> playFailureSound() async {
    await _audioPlayer.play(AssetSource('audio/failure.ogg'));
  }

  Future<void> playBackgroundMusic() async {
    await _audioPlayer.play(AssetSource('audio/background.ogg'), volume: 0.5);
    _audioPlayer.setReleaseMode(ReleaseMode.loop);
  }

  void dispose() {
    _audioPlayer.dispose();
  }
}
