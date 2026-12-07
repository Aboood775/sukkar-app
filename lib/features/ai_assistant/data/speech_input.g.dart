// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'speech_input.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(speechInput)
final speechInputProvider = SpeechInputProvider._();

final class SpeechInputProvider
    extends $FunctionalProvider<SpeechInput, SpeechInput, SpeechInput>
    with $Provider<SpeechInput> {
  SpeechInputProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'speechInputProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$speechInputHash();

  @$internal
  @override
  $ProviderElement<SpeechInput> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  SpeechInput create(Ref ref) {
    return speechInput(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SpeechInput value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SpeechInput>(value),
    );
  }
}

String _$speechInputHash() => r'1a7a0d39f0644a217e9198a0bd106dbe645b916c';
