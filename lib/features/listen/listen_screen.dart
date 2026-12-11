import 'package:flutter/material.dart';
import '../../l10n/app_strings.dart';
import '../../models/verse.dart';
import '../../repositories/gita_repository.dart';
import '../../services/audio_playback_controller.dart';
import '../../services/narration_preparation_service.dart';

// Deliberately silent until a native local engine is introduced in Phase 4C.
class _PreviewEngine implements LocalAudioEngine {
  @override
  Future<bool> supports(NarrationSegment segment) async => false;
  @override
  Future<void> play(NarrationSegment segment, double speed) async {
    throw UnsupportedError('Audio engine not connected');
  }

  @override
  Future<void> stop() async {}
}

class ListenScreen extends StatefulWidget {
  final Verse verse;
  const ListenScreen({super.key, required this.verse});
  @override
  State<ListenScreen> createState() => _ListenScreenState();
}

class _ListenScreenState extends State<ListenScreen> {
  final _controller = AudioPlaybackController(_PreviewEngine());
  late Verse _verse = widget.verse;
  List<Verse> _verses = [];
  String? _language;
  ListeningMode _mode = ListeningMode.complete;
  bool _loading = true;
  bool _navigationFailed = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_language == null) {
      _language = AppStrings.of(context).language;
      _initialize();
    }
  }

  Future<void> _initialize() async {
    await _controller.load(_verse, _language!, _mode);
    try {
      final verses = await GitaRepository().getVersesByChapter(_verse.chapter);
      if (!mounted) return;
      setState(() {
        _verses = verses;
        _loading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _navigationFailed = true;
        _loading = false;
      });
    }
  }

  Future<void> _reload() async {
    setState(() {
      _loading = true;
    });
    await _controller.load(_verse, _language!, _mode);
    if (!mounted) return;
    setState(() {
      _loading = false;
    });
  }

  String _label(String en, String te, String hi, String sa) {
    switch (AppStrings.of(context).language) {
      case 'te':
        return te;
      case 'hi':
        return hi;
      case 'sa':
        return sa;
      default:
        return en;
    }
  }

  String _modeLabel(ListeningMode mode, AppStrings s) {
    switch (mode) {
      case ListeningMode.sanskritOnly:
        return _label(
          'Sanskrit Only',
          'సంస్కృత శ్లోకం మాత్రమే',
          'केवल संस्कृत श्लोक',
          'केवलं संस्कृतश्लोकः',
        );
      case ListeningMode.simpleMeaning:
        return s.simpleMeaning;
      case ListeningMode.wordMeaning:
        return _label('Word Meaning', 'పదార్థం', 'शब्दार्थ', 'पदार्थः');
      case ListeningMode.detailedMeaning:
        return s.detailedMeaning;
      case ListeningMode.practicalWisdom:
        return s.practicalWisdom;
      case ListeningMode.complete:
        return _label(
          'Complete Experience',
          'సంపూర్ణ శ్రవణం',
          'सम्पूर्ण श्रवण',
          'सम्पूर्णश्रवणम्',
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);
    final index = _verses.indexWhere((v) => v.verse == _verse.verse);
    return Scaffold(
      appBar: AppBar(
        title: Text(_label('NOW LISTENING', 'శ్రవణం', 'श्रवण', 'श्रवणम्')),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.asset(
                'assets/images/home_hero.png',
                height: 180,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              s.verseReference(_verse.chapter, _verse.verse),
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 12),
            Text(_verse.sanskrit, textAlign: TextAlign.center),
            const SizedBox(height: 20),
            DropdownButtonFormField<ListeningMode>(
              initialValue: _mode,
              isExpanded: true,
              decoration: InputDecoration(
                labelText: _label(
                  'Listening mode',
                  'శ్రవణ విధానం',
                  'श्रवण विधि',
                  'श्रवणविधिः',
                ),
              ),
              items: ListeningMode.values
                  .map(
                    (m) => DropdownMenuItem(
                      value: m,
                      child: Text(
                        _modeLabel(m, s),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  )
                  .toList(),
              onChanged: _loading
                  ? null
                  : (m) {
                      if (m == null) return;
                      _mode = m;
                      _reload();
                    },
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              initialValue: _language,
              isExpanded: true,
              decoration: InputDecoration(
                labelText: _label(
                  'Narration language',
                  'శ్రవణ భాష',
                  'श्रवण भाषा',
                  'श्रवणभाषा',
                ),
              ),
              items: const [
                DropdownMenuItem(value: 'en', child: Text('English')),
                DropdownMenuItem(value: 'te', child: Text('తెలుగు')),
                DropdownMenuItem(value: 'hi', child: Text('हिन्दी')),
                DropdownMenuItem(value: 'sa', child: Text('संस्कृतम्')),
              ],
              onChanged: _loading
                  ? null
                  : (l) {
                      if (l == null) return;
                      _language = l;
                      _reload();
                    },
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                IconButton(
                  tooltip: _label(
                    'Previous shloka',
                    'మునుపటి శ్లోకం',
                    'पिछला श्लोक',
                    'पूर्वश्लोकः',
                  ),
                  onPressed: !_loading && index > 0
                      ? () {
                          _verse = _verses[index - 1];
                          _reload();
                        }
                      : null,
                  icon: const Icon(Icons.skip_previous, size: 32),
                ),
                const IconButton(
                  onPressed: null,
                  icon: Icon(Icons.play_circle_fill, size: 64),
                ),
                IconButton(
                  tooltip: _label(
                    'Next shloka',
                    'తదుపరి శ్లోకం',
                    'अगला श्लोक',
                    'अग्रिमश्लोकः',
                  ),
                  onPressed:
                      !_loading && index >= 0 && index + 1 < _verses.length
                      ? () {
                          _verse = _verses[index + 1];
                          _reload();
                        }
                      : null,
                  icon: const Icon(Icons.skip_next, size: 32),
                ),
              ],
            ),
            Text(s.audioComingSoon, textAlign: TextAlign.center),
            if (_navigationFailed)
              Text(
                _label(
                  'Chapter navigation unavailable',
                  'అధ్యాయ నావిగేషన్ అందుబాటులో లేదు',
                  'अध्याय नेविगेशन उपलब्ध नहीं है',
                  'अध्यायसञ्चरणम् अनुपलब्धम्',
                ),
              ),
            if (_loading) const LinearProgressIndicator(),
            if (!_loading && _controller.segments.isEmpty)
              Text(
                _label(
                  'No narration content for this selection',
                  'ఈ ఎంపికకు శ్రవణ విషయం లేదు',
                  'इस चयन के लिए श्रवण सामग्री नहीं है',
                  'अस्य चयनस्य श्रवणसामग्री नास्ति',
                ),
              ),
            const SizedBox(height: 16),
            DropdownButtonFormField<double>(
              initialValue: _controller.speed,
              decoration: InputDecoration(
                labelText: _label('Speed', 'వేగం', 'गति', 'गतिः'),
              ),
              items: [0.5, 0.75, 1.0, 1.25, 1.5, 2.0]
                  .map((v) => DropdownMenuItem(value: v, child: Text('$v×')))
                  .toList(),
              onChanged: (v) {
                if (v == null) return;
                setState(() {
                  _controller.setSpeed(v);
                });
              },
            ),
            SwitchListTile(
              title: Text(
                _label(
                  'Repeat shloka',
                  'శ్లోకం పునరావృతం',
                  'श्लोक दोहराएँ',
                  'श्लोकपुनरावृत्तिः',
                ),
              ),
              value: _controller.repeat,
              onChanged: (v) => setState(() {
                _controller.setRepeat(v);
              }),
            ),
            SwitchListTile(
              title: Text(
                _label(
                  'Continuous listening',
                  'నిరంతర శ్రవణం',
                  'निरंतर श्रवण',
                  'निरन्तरश्रवणम्',
                ),
              ),
              value: _controller.continuous,
              onChanged: (v) => setState(() {
                _controller.setContinuous(v);
              }),
            ),
            OutlinedButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                _label(
                  'Return to reading',
                  'పఠనానికి తిరిగి వెళ్లండి',
                  'पठन पर लौटें',
                  'पठनं प्रति प्रत्यागच्छतु',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
