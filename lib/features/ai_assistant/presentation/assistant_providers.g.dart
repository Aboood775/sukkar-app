// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'assistant_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The assistant conversation. Survives tab switches; starts over for a
/// different account.

@ProviderFor(AssistantChat)
final assistantChatProvider = AssistantChatProvider._();

/// The assistant conversation. Survives tab switches; starts over for a
/// different account.
final class AssistantChatProvider
    extends $NotifierProvider<AssistantChat, ChatState> {
  /// The assistant conversation. Survives tab switches; starts over for a
  /// different account.
  AssistantChatProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'assistantChatProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$assistantChatHash();

  @$internal
  @override
  AssistantChat create() => AssistantChat();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ChatState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ChatState>(value),
    );
  }
}

String _$assistantChatHash() => r'72c44e6c40917fb17bfe611ca206261ab2f6d57c';

/// The assistant conversation. Survives tab switches; starts over for a
/// different account.

abstract class _$AssistantChat extends $Notifier<ChatState> {
  ChatState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ChatState, ChatState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ChatState, ChatState>,
              ChatState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
