import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../app/locale_provider.dart';
import '../data/speech_input.dart';

part 'voice_providers.g.dart';

class VoiceState {
  const VoiceState({this.listening = false, this.text = ''});

  final bool listening;

  /// Words heard so far in this hold.
  final String text;
}

/// Hold-to-talk: [start] on press, [stop] on release returns what was said.
@riverpod
class VoiceCapture extends _$VoiceCapture {
  @override
  VoiceState build() => const VoiceState();

  /// Throws [SpeechException] when the phone can't listen.
  Future<void> start() async {
    if (state.listening) return;
    state = const VoiceState(listening: true);
    try {
      await ref.read(speechInputProvider).start(
            languageCode: ref.read(appLocaleProvider).languageCode,
            onText: (text) {
              if (ref.mounted && state.listening) state = VoiceState(listening: true, text: text);
            },
          );
    } on SpeechException {
      if (ref.mounted) state = const VoiceState();
      rethrow;
    }
  }

  Future<String> stop() async {
    if (!state.listening) return '';
    final heard = state.text;
    final text = await ref.read(speechInputProvider).stop();
    if (ref.mounted) state = const VoiceState();
    return (text.isNotEmpty ? text : heard).trim();
  }
}
