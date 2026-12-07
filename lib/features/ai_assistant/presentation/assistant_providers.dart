import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../app/locale_provider.dart';
import '../../auth/presentation/auth_providers.dart';
import '../../branches/presentation/branches_providers.dart';
import '../../cart/domain/cart_line.dart';
import '../../cart/presentation/cart_providers.dart';
import '../data/supabase_assistant_repository.dart';
import '../domain/assistant.dart';

part 'assistant_providers.g.dart';

/// A cart change the assistant made, which the person can undo.
class AppliedAction {
  const AppliedAction(this.line, {this.undone = false});

  final CartLine line;
  final bool undone;
}

class ChatMessage {
  const ChatMessage({
    required this.fromUser,
    required this.text,
    this.products = const [],
    this.actions = const [],
    this.failure,
  });

  final bool fromUser;
  final String text;
  final List<AssistantProduct> products;
  final List<AppliedAction> actions;

  /// Set on an assistant bubble that reports an error (not sent as history).
  final Object? failure;

  bool get isError => failure != null;

  ChatMessage copyWith({List<AppliedAction>? actions}) => ChatMessage(
        fromUser: fromUser,
        text: text,
        products: products,
        actions: actions ?? this.actions,
        failure: failure,
      );
}

class ChatState {
  const ChatState({this.messages = const [], this.sending = false});

  final List<ChatMessage> messages;
  final bool sending;
}

/// The assistant conversation. Survives tab switches; starts over for a
/// different account.
@Riverpod(keepAlive: true)
class AssistantChat extends _$AssistantChat {
  @override
  ChatState build() {
    ref.watch(currentUserProvider)?.id; // new account → new chat
    return const ChatState();
  }

  Future<void> send(String text) async {
    final message = text.trim();
    if (message.isEmpty || state.sending) return;
    state = ChatState(messages: [...state.messages, ChatMessage(fromUser: true, text: message)], sending: true);
    await _ask();
  }

  /// Re-asks after an error bubble.
  Future<void> retry() async {
    if (state.sending || state.messages.isEmpty || !state.messages.last.isError) return;
    state = ChatState(messages: state.messages.sublist(0, state.messages.length - 1), sending: true);
    await _ask();
  }

  Future<void> _ask() async {
    final history = [
      for (final m in state.messages)
        if (!m.isError) (fromUser: m.fromUser, text: _historyText(m)),
    ];
    try {
      final reply = await ref.read(assistantRepositoryProvider).send(
            history: history,
            cart: ref.read(cartProvider),
            locale: ref.read(appLocaleProvider).languageCode,
            location: ref.read(userLocationProvider).value,
          );
      if (!ref.mounted) return;
      final cart = ref.read(cartProvider.notifier);
      for (final action in reply.actions) {
        cart.add(action.line);
      }
      state = ChatState(messages: [
        ...state.messages,
        ChatMessage(
          fromUser: false,
          text: reply.text,
          products: reply.products,
          actions: [for (final a in reply.actions) AppliedAction(a.line)],
        ),
      ]);
    } catch (e) {
      if (!ref.mounted) return;
      state = ChatState(messages: [...state.messages, ChatMessage(fromUser: false, text: '', failure: e)]);
    }
  }

  /// What the model sees of a past assistant turn: its text plus what it
  /// added (or what was undone), so it doesn't lose track of the cart.
  static String _historyText(ChatMessage m) {
    if (m.fromUser || m.actions.isEmpty) return m.text;
    final notes = [
      for (final a in m.actions)
        '[${a.undone ? 'removed by customer' : 'added to cart'}: ${a.line.nameAr}'
            '${a.line.optionNameAr == null ? '' : ' - ${a.line.optionNameAr}'} × ${a.line.quantity}]',
    ];
    return [m.text, ...notes].where((s) => s.isNotEmpty).join('\n');
  }

  void undo(int messageIndex, int actionIndex) {
    final message = state.messages[messageIndex];
    final action = message.actions[actionIndex];
    if (action.undone) return;
    ref.read(cartProvider.notifier).subtract(action.line.key, action.line.quantity);
    final actions = [...message.actions]..[actionIndex] = AppliedAction(action.line, undone: true);
    final messages = [...state.messages]..[messageIndex] = message.copyWith(actions: actions);
    state = ChatState(messages: messages, sending: state.sending);
  }

  void clear() {
    if (!state.sending) state = const ChatState();
  }
}
