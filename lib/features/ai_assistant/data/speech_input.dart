import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:speech_to_text/speech_to_text.dart';

part 'speech_input.g.dart';

enum SpeechFailure { unavailable, noPermission }

class SpeechException implements Exception {
  const SpeechException(this.failure);

  final SpeechFailure failure;

  @override
  String toString() => 'SpeechException($failure)';
}

/// Device speech-to-text, behind an interface so tests can fake it.
abstract interface class SpeechInput {
  /// Starts listening in [languageCode] ('ar' → Egyptian Arabic when the
  /// phone has it). [onText] gets the words so far. Throws [SpeechException].
  Future<void> start({required String languageCode, required void Function(String text) onText});

  /// Stops and returns the final words (may be empty).
  Future<String> stop();

  Future<void> cancel();
}

class DeviceSpeechInput implements SpeechInput {
  final _speech = SpeechToText();
  String _text = '';
  Completer<String>? _final;

  @override
  Future<void> start({required String languageCode, required void Function(String text) onText}) async {
    final ready = await _speech.initialize(
      onError: (_) => _finish(),
      onStatus: (status) {
        if (status == SpeechToText.doneStatus || status == SpeechToText.notListeningStatus) _finish();
      },
      finalTimeout: const Duration(milliseconds: 1200),
    );
    if (!ready) {
      throw SpeechException(
        await _speech.hasPermission ? SpeechFailure.unavailable : SpeechFailure.noPermission,
      );
    }
    _text = '';
    _final = Completer<String>();
    await _speech.listen(
      onResult: (result) {
        _text = result.recognizedWords;
        onText(_text);
        if (result.finalResult) _finish();
      },
      listenOptions: SpeechListenOptions(
        localeId: await _localeFor(languageCode),
        partialResults: true,
        listenMode: ListenMode.dictation,
        cancelOnError: true,
        listenFor: const Duration(seconds: 45),
        pauseFor: const Duration(seconds: 6),
      ),
    );
  }

  /// Egyptian Arabic first, then any Arabic, then the system default.
  Future<String?> _localeFor(String languageCode) async {
    final locales = (await _speech.locales()).map((l) => l.localeId.replaceAll('-', '_')).toList();
    final preferred = languageCode == 'ar' ? ['ar_EG', 'ar_SA', 'ar'] : ['en_US', 'en_GB', 'en'];
    for (final id in preferred) {
      final match = locales.where((l) => l == id || l.startsWith('${id}_')).firstOrNull;
      if (match != null) return match;
    }
    return languageCode == 'ar' ? 'ar_EG' : null;
  }

  void _finish() {
    final done = _final;
    if (done != null && !done.isCompleted) done.complete(_text);
  }

  @override
  Future<String> stop() async {
    await _speech.stop();
    final done = _final;
    if (done == null) return _text;
    // The final words arrive shortly after stop().
    return done.future.timeout(const Duration(milliseconds: 1500), onTimeout: () => _text);
  }

  @override
  Future<void> cancel() async {
    await _speech.cancel();
    _finish();
  }
}

@Riverpod(keepAlive: true)
SpeechInput speechInput(Ref ref) => DeviceSpeechInput();
