import 'package:flutter/foundation.dart';
import '../models/verse.dart';
import 'narration_preparation_service.dart';

enum PlaybackStatus { idle, playing, paused, completed, unavailable, failed }

/// Implementations must use local audio only. play completes when a segment ends.
abstract class LocalAudioEngine {
  Future<bool> supports(NarrationSegment segment);
  Future<void> play(NarrationSegment segment, double speed);
  Future<void> stop();
}

class AudioPlaybackController extends ChangeNotifier {
  AudioPlaybackController(this.engine);
  final LocalAudioEngine engine;
  final _preparation = const NarrationPreparationService();
  List<NarrationSegment> _segments = const [];
  List<NarrationSegment> get segments => _segments;
  PlaybackStatus status = PlaybackStatus.idle;
  int index = 0;
  double speed = 1;
  bool repeat = false;
  bool continuous = false;
  String? error;
  int _generation = 0;
  bool _disposed = false;

  Future<void> load(Verse verse, String language, ListeningMode mode) async {
    await stop();
    if (_disposed) return;
    _segments = _preparation.prepare(verse, languageCode: language, mode: mode);
    index = 0;
    notifyListeners();
  }

  void setSpeed(double value) {
    if (!value.isFinite || value < 0.5 || value > 2) {
      throw ArgumentError.value(value);
    }
    speed = value;
    notifyListeners();
  }

  void setRepeat(bool value) {
    repeat = value;
    notifyListeners();
  }

  void setContinuous(bool value) {
    continuous = value;
    notifyListeners();
  }

  Future<void> play() async {
    if (_disposed || status == PlaybackStatus.playing || _segments.isEmpty) {
      return;
    }
    if (index >= _segments.length) index = 0;
    final generation = ++_generation;
    status = PlaybackStatus.playing;
    error = null;
    notifyListeners();
    try {
      while (!_disposed && generation == _generation) {
        final segment = _segments[index];
        final supported = await engine.supports(segment);
        if (_disposed || generation != _generation) return;
        if (!supported) {
          status = PlaybackStatus.unavailable;
          error = 'Voice or recording unavailable: ${segment.languageCode}';
          notifyListeners();
          return;
        }
        await engine.play(segment, speed);
        if (_disposed || generation != _generation) return;
        index++;
        if (index == _segments.length) {
          if (repeat) {
            index = 0;
          } else {
            status = PlaybackStatus.completed;
            notifyListeners();
            return;
          }
        }
        notifyListeners();
      }
    } catch (e) {
      if (_disposed || generation != _generation) return;
      status = PlaybackStatus.failed;
      error = e.toString();
      notifyListeners();
    }
  }

  /// Pause stops the current segment; resume restarts that segment.
  Future<void> pause() async {
    if (status != PlaybackStatus.playing) return;
    await _halt(PlaybackStatus.paused);
  }

  Future<void> stop() => _halt(PlaybackStatus.idle, reset: true);

  Future<void> _halt(PlaybackStatus target, {bool reset = false}) async {
    final generation = ++_generation;
    try {
      await engine.stop();
      if (_disposed || generation != _generation) return;
      if (reset) index = 0;
      error = null;
      status = target;
    } catch (e) {
      if (_disposed || generation != _generation) return;
      status = PlaybackStatus.failed;
      error = e.toString();
    }
    notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    _generation++;
    engine.stop().catchError((Object _) {});
    super.dispose();
  }
}
