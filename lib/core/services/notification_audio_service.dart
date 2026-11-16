import 'package:audioplayers/audioplayers.dart';

/// Centralized audio service for playing YallaCars custom notification alerts.
class NotificationAudioService {
  final AudioPlayer _player;

  NotificationAudioService({AudioPlayer? player})
      : _player = player ?? AudioPlayer();

  /// Plays the custom YallaCars notification sound (`assets/sounds/notification_sound.mp3`).
  Future<void> playNotificationSound({double volume = 1.0}) async {
    try {
      await _player.stop();
      await _player.setVolume(volume);
      await _player.play(AssetSource('sounds/notification_sound.mp3'));
    } catch (_) {
      // Gracefully ignore audio errors (e.g. headless tests or silent mode)
    }
  }

  Future<void> stop() async {
    try {
      await _player.stop();
    } catch (_) {}
  }

  void dispose() {
    _player.dispose();
  }
}

