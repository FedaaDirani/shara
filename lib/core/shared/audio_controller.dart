import 'package:audioplayers/audioplayers.dart';

class AudioController {
  static final AudioPlayer player = AudioPlayer();

  static Future<void> init() async {
    await player.setAudioContext(
      AudioContext(
        iOS: AudioContextIOS(),
        android: AudioContextAndroid(
          isSpeakerphoneOn: true,
          stayAwake: false,
          contentType: AndroidContentType.music,
          usageType: AndroidUsageType.media,
          audioFocus: AndroidAudioFocus.gain,
        ),
      ),
    );
  }

  static Future<void> play(String fileName) async {
    try {
      await player.stop();
      await player.play(AssetSource(fileName));
    } catch (e) {
      print("Audio error: $e");
    }
  }
}
