import 'package:audioplayers/audioplayers.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:yalla_cars/core/services/notification_audio_service.dart';

class MockAudioPlayer extends Mock implements AudioPlayer {}

void main() {
  setUpAll(() {
    registerFallbackValue(AssetSource('sounds/notification_sound.mp3'));
  });

  group('NotificationAudioService Tests', () {
    late MockAudioPlayer mockPlayer;
    late NotificationAudioService service;

    setUp(() {
      mockPlayer = MockAudioPlayer();
      service = NotificationAudioService(player: mockPlayer);
    });

    test('playNotificationSound stops previous audio, sets volume, and plays asset source',
        () async {
      when(() => mockPlayer.stop()).thenAnswer((_) async {});
      when(() => mockPlayer.setVolume(any())).thenAnswer((_) async {});
      when(() => mockPlayer.play(any())).thenAnswer((_) async {});

      await service.playNotificationSound();

      verify(() => mockPlayer.stop()).called(1);
      verify(() => mockPlayer.setVolume(1.0)).called(1);
      verify(() => mockPlayer.play(any())).called(1);
    });

    test('stop delegates to player', () async {
      when(() => mockPlayer.stop()).thenAnswer((_) async {});
      await service.stop();
      verify(() => mockPlayer.stop()).called(1);
    });
  });
}

