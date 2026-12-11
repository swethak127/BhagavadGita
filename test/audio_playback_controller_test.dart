import 'package:flutter_test/flutter_test.dart';
import 'package:gita_app/models/verse.dart';
import 'package:gita_app/services/audio_playback_controller.dart';
import 'package:gita_app/services/narration_preparation_service.dart';

class FakeEngine implements LocalAudioEngine {
  bool available = true;
  bool fail = false;
  final played = <String>[];
  @override
  Future<bool> supports(NarrationSegment segment) async => available;
  @override
  Future<void> play(NarrationSegment segment, double speed) async {
    if (fail) throw StateError('Playback failed');
    played.add(segment.text);
  }

  @override
  Future<void> stop() async {}
}

void main() {
  final verse = Verse.fromJson({
    'chapter': 1,
    'verse': 1,
    'sanskrit': 'श्लोकः',
    'transliteration': 'shloka',
    'translation': 'Translation',
    'simpleMeaning': 'Simple',
    'reflection': '',
    'modernExample': '',
    'lifeLesson': '',
    'explanation': 'Detailed',
  });
  late FakeEngine engine;
  late AudioPlaybackController controller;
  setUp(() {
    engine = FakeEngine();
    controller = AudioPlaybackController(engine);
  });
  tearDown(() => controller.dispose());
  test('plays prepared segments in order', () async {
    await controller.load(verse, 'en', ListeningMode.simpleMeaning);
    await controller.play();
    expect(engine.played, ['Translation', 'Simple']);
    expect(controller.status, PlaybackStatus.completed);
  });
  test('unavailable voice stops without fallback', () async {
    engine.available = false;
    await controller.load(verse, 'en', ListeningMode.simpleMeaning);
    await controller.play();
    expect(controller.status, PlaybackStatus.unavailable);
    expect(engine.played, isEmpty);
  });
  test('engine error is reported', () async {
    engine.fail = true;
    await controller.load(verse, 'en', ListeningMode.simpleMeaning);
    await controller.play();
    expect(controller.status, PlaybackStatus.failed);
    expect(controller.error, isNotNull);
  });
  test('settings validate speed and retain preferences in memory', () {
    controller.setSpeed(1.5);
    controller.setRepeat(true);
    controller.setContinuous(true);
    expect(controller.speed, 1.5);
    expect(controller.repeat, isTrue);
    expect(controller.continuous, isTrue);
    expect(() => controller.setSpeed(0), throwsArgumentError);
  });
  test('stop resets position', () async {
    await controller.load(verse, 'en', ListeningMode.simpleMeaning);
    await controller.play();
    await controller.stop();
    expect(controller.index, 0);
    expect(controller.status, PlaybackStatus.idle);
  });
}
