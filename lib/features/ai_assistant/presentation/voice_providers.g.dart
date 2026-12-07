// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'voice_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Hold-to-talk: [start] on press, [stop] on release returns what was said.

@ProviderFor(VoiceCapture)
final voiceCaptureProvider = VoiceCaptureProvider._();

/// Hold-to-talk: [start] on press, [stop] on release returns what was said.
final class VoiceCaptureProvider
    extends $NotifierProvider<VoiceCapture, VoiceState> {
  /// Hold-to-talk: [start] on press, [stop] on release returns what was said.
  VoiceCaptureProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'voiceCaptureProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$voiceCaptureHash();

  @$internal
  @override
  VoiceCapture create() => VoiceCapture();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(VoiceState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<VoiceState>(value),
    );
  }
}

String _$voiceCaptureHash() => r'46018fc614e5528ca7ce76712ea2f1a8251288d7';

/// Hold-to-talk: [start] on press, [stop] on release returns what was said.

abstract class _$VoiceCapture extends $Notifier<VoiceState> {
  VoiceState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<VoiceState, VoiceState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<VoiceState, VoiceState>,
              VoiceState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
