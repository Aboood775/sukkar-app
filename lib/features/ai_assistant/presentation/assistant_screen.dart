import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/router.dart';
import '../../../app/theme.dart';
import '../../../core/errors/error_message.dart';
import '../../../core/utils/localized.dart';
import '../../../core/utils/price_format.dart';
import '../../../core/widgets/app_network_image.dart';
import '../../../core/widgets/glass.dart';
import '../../../core/widgets/pill_button.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../cart/presentation/widgets/cart_widgets.dart';
import '../data/speech_input.dart';
import '../domain/assistant.dart';
import 'assistant_providers.dart';
import 'voice_providers.dart';

/// Chat with the Sukkar assistant (Gemini behind the `ai-assistant` Edge
/// Function). Cart changes it makes show as chips with undo.
class AssistantScreen extends ConsumerStatefulWidget {
  const AssistantScreen({super.key});

  @override
  ConsumerState<AssistantScreen> createState() => _AssistantScreenState();
}

class _AssistantScreenState extends ConsumerState<AssistantScreen> {
  final _input = TextEditingController();
  final _scroll = ScrollController();

  @override
  void dispose() {
    _input.dispose();
    _scroll.dispose();
    super.dispose();
  }

  Future<void> _send([String? text]) async {
    final message = (text ?? _input.text).trim();
    if (message.isEmpty || ref.read(assistantChatProvider).sending) return;
    _input.clear();
    await ref.read(assistantChatProvider.notifier).send(message);
  }

  static bool _canFollowUp(ChatState chat) =>
      chat.messages.isNotEmpty && !chat.messages.last.fromUser && !chat.messages.last.isError;

  void _toast(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message), duration: const Duration(seconds: 2)));
  }

  Future<void> _startVoice() async {
    final l10n = AppLocalizations.of(context);
    HapticFeedback.mediumImpact();
    try {
      await ref.read(voiceCaptureProvider.notifier).start();
    } on SpeechException catch (e) {
      if (mounted) {
        _toast(e.failure == SpeechFailure.noPermission ? l10n.voiceNoPermission : l10n.voiceUnavailable);
      }
    }
  }

  Future<void> _stopVoice() async {
    final l10n = AppLocalizations.of(context);
    // Start failed (and already said why): nothing to stop.
    if (!ref.read(voiceCaptureProvider).listening) return;
    final text = await ref.read(voiceCaptureProvider.notifier).stop();
    if (!mounted) return;
    if (text.isEmpty) {
      _toast(l10n.voiceNothingHeard);
    } else {
      await _send(text);
    }
  }

  void _scrollToEnd() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scroll.hasClients) return;
      _scroll.animateTo(
        _scroll.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutCubic,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final t = context.tokens;
    final theme = Theme.of(context);
    final chat = ref.watch(assistantChatProvider);
    ref.listen(assistantChatProvider, (prev, next) {
      if (prev?.messages.length != next.messages.length || prev?.sending != next.sending) _scrollToEnd();
    });
    final keyboardOpen = View.of(context).viewInsets.bottom > 0;

    return SafeArea(
      bottom: false,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 8, 18, 8),
            child: Row(
              children: [
                const _Orb(size: 44),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.assistantTitle,
                        style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600),
                      ),
                      Text(
                        chat.sending ? l10n.assistantTyping : 'Gemini',
                        style: theme.textTheme.bodySmall?.copyWith(color: chat.sending ? t.brand : t.t3),
                      ),
                    ],
                  ),
                ),
                if (chat.messages.isNotEmpty) ...[
                  RoundIconButton(
                    icon: Icons.add_comment_outlined,
                    tooltip: l10n.newChat,
                    onPressed: chat.sending ? null : ref.read(assistantChatProvider.notifier).clear,
                  ),
                  const SizedBox(width: 8),
                ],
                const CartButton(),
              ],
            ),
          ),
          Expanded(
            child: chat.messages.isEmpty
                ? _Welcome(onPrompt: _send)
                : ListView.builder(
                    controller: _scroll,
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                    // After the last reply: one-tap follow-ups.
                    itemCount:
                        chat.messages.length + (chat.sending || !_canFollowUp(chat) ? 0 : 1) + (chat.sending ? 1 : 0),
                    itemBuilder: (context, i) {
                      if (i == chat.messages.length) {
                        return chat.sending ? const _TypingBubble() : _QuickReplies(onTap: _send);
                      }
                      return _MessageView(index: i, message: chat.messages[i]);
                    },
                  ),
          ),
          Padding(
            // The shell reports the floating nav (hidden while typing) as bottom padding.
            padding: EdgeInsets.fromLTRB(14, 4, 14, MediaQuery.paddingOf(context).bottom + 8),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (!keyboardOpen)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Text(
                      l10n.assistantDisclaimer,
                      style: theme.textTheme.labelSmall?.copyWith(color: t.t3, fontSize: 10.5),
                    ),
                  ),
                _InputBar(
                  controller: _input,
                  enabled: !chat.sending,
                  voice: ref.watch(voiceCaptureProvider),
                  onSend: _send,
                  onVoiceStart: _startVoice,
                  onVoiceEnd: _stopVoice,
                  onVoiceTap: () => _toast(l10n.holdToTalk),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Orb extends StatelessWidget {
  const _Orb({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [t.accent1, t.accent2],
        ),
        boxShadow: [BoxShadow(color: t.accent2.withValues(alpha: .35), blurRadius: 18, offset: const Offset(0, 6))],
      ),
      child: Icon(Icons.auto_awesome, color: t.onAccent, size: size * .48),
    );
  }
}

class _Welcome extends StatelessWidget {
  const _Welcome({required this.onPrompt});

  final ValueChanged<String> onPrompt;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final t = context.tokens;
    final theme = Theme.of(context);
    final prompts = [
      (Icons.cake_outlined, l10n.assistantPrompt1),
      (Icons.local_fire_department_outlined, l10n.assistantPrompt2),
      (Icons.payments_outlined, l10n.assistantPrompt3),
      (Icons.storefront_outlined, l10n.assistantPrompt4),
      (Icons.sell_outlined, l10n.assistantPrompt5),
    ];
    return ListView(
      padding: const EdgeInsets.fromLTRB(18, 18, 18, 18),
      children: [
        const Center(child: _Orb(size: 84)),
        const SizedBox(height: 18),
        Text(
          l10n.assistantTitle,
          textAlign: TextAlign.center,
          style: theme.textTheme.displaySmall?.copyWith(fontSize: 28),
        ),
        const SizedBox(height: 6),
        Text(
          l10n.assistantSubtitle,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyLarge?.copyWith(color: t.t2),
        ),
        const SizedBox(height: 22),
        for (final (icon, prompt) in prompts) ...[
          GlassCard(
            radius: 20,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            onTap: () => onPrompt(prompt),
            child: Row(
              children: [
                Icon(icon, size: 20, color: t.brand),
                const SizedBox(width: 12),
                Expanded(child: Text(prompt, style: theme.textTheme.bodyLarge)),
                Icon(Icons.north_west_rounded, size: 18, color: t.t3),
              ],
            ),
          ),
          const SizedBox(height: 8),
        ],
      ],
    );
  }
}

class _MessageView extends ConsumerWidget {
  const _MessageView({required this.index, required this.message});

  final int index;
  final ChatMessage message;

  String _errorText(AppLocalizations l10n, Object error) => switch (error) {
    AssistantException(failure: AssistantFailure.notConfigured) => l10n.assistantNotConfigured,
    AssistantException(failure: AssistantFailure.rateLimited) => l10n.assistantBusy,
    AssistantException() => l10n.assistantError,
    _ => errorMessage(l10n, error) == l10n.errorNetwork ? l10n.errorNetwork : l10n.assistantError,
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final t = context.tokens;
    final theme = Theme.of(context);
    final chat = ref.read(assistantChatProvider.notifier);
    final maxWidth = MediaQuery.sizeOf(context).width * .8;

    if (message.fromUser) {
      return Align(
        alignment: AlignmentDirectional.centerEnd,
        child: Container(
          constraints: BoxConstraints(maxWidth: maxWidth),
          margin: const EdgeInsets.symmetric(vertical: 5),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: t.brand,
            borderRadius: const BorderRadiusDirectional.only(
              topStart: Radius.circular(20),
              topEnd: Radius.circular(20),
              bottomStart: Radius.circular(20),
              bottomEnd: Radius.circular(6),
            ).resolve(Directionality.of(context)),
          ),
          child: Text(message.text, style: theme.textTheme.bodyLarge?.copyWith(color: t.onBrand)),
        ),
      );
    }

    if (message.failure case final failure?) {
      return _AssistantBubble(
        maxWidth: maxWidth,
        borderColor: t.error,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(_errorText(l10n, failure), style: theme.textTheme.bodyMedium?.copyWith(color: t.error)),
            const SizedBox(height: 8),
            PillButton(
              variant: PillVariant.neutral,
              icon: Icons.refresh_rounded,
              label: l10n.retry,
              onPressed: chat.retry,
            ),
          ],
        ),
      );
    }

    final text = message.text.isEmpty && message.actions.isEmpty && message.products.isEmpty
        ? l10n.assistantEmptyReply
        : message.text;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (text.isNotEmpty)
          _AssistantBubble(
            maxWidth: maxWidth,
            child: Text(text, style: theme.textTheme.bodyLarge),
          ),
        if (message.products.isNotEmpty)
          SizedBox(
            height: 168,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(vertical: 4),
              itemCount: message.products.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, i) => _ProductMiniCard(product: message.products[i]),
            ),
          ),
        for (var i = 0; i < message.actions.length; i++)
          _ActionChip(action: message.actions[i], onUndo: () => chat.undo(index, i)),
      ],
    );
  }
}

class _AssistantBubble extends StatelessWidget {
  const _AssistantBubble({required this.child, required this.maxWidth, this.borderColor});

  final Widget child;
  final double maxWidth;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: Container(
        constraints: BoxConstraints(maxWidth: maxWidth),
        margin: const EdgeInsets.symmetric(vertical: 5),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: t.pop,
          border: Border.all(color: borderColor ?? t.bd),
          borderRadius: const BorderRadiusDirectional.only(
            topStart: Radius.circular(20),
            topEnd: Radius.circular(20),
            bottomStart: Radius.circular(6),
            bottomEnd: Radius.circular(20),
          ).resolve(Directionality.of(context)),
          boxShadow: t.cardShadow.skip(1).toList(),
        ),
        child: child,
      ),
    );
  }
}

class _ProductMiniCard extends StatelessWidget {
  const _ProductMiniCard({required this.product});

  final AssistantProduct product;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final t = context.tokens;
    final theme = Theme.of(context);
    return SizedBox(
      width: 136,
      child: GlassCard(
        radius: 20,
        padding: const EdgeInsets.all(8),
        onTap: () => context.push(AppRoutes.product(product.id)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: AppNetworkImage(path: product.imageUrl, borderRadius: BorderRadius.circular(14)),
            ),
            const SizedBox(height: 6),
            Text(
              context.pick(product.nameAr, product.nameEn),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600, fontSize: 13),
            ),
            Text(
              formatPrice(l10n, product.price),
              style: theme.textTheme.labelLarge?.copyWith(color: t.brand, fontWeight: FontWeight.w700),
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionChip extends StatelessWidget {
  const _ActionChip({required this.action, required this.onUndo});

  final AppliedAction action;
  final VoidCallback onUndo;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final t = context.tokens;
    final theme = Theme.of(context);
    final line = action.line;
    final option = context.pickOrNull(line.optionNameAr, line.optionNameEn);
    final item = '${context.pick(line.nameAr, line.nameEn)}${option == null ? '' : ' - $option'} × ${line.quantity}';
    return Padding(
      padding: const EdgeInsets.only(top: 4, bottom: 2),
      child: Container(
        padding: const EdgeInsetsDirectional.fromSTEB(10, 4, 4, 4),
        decoration: BoxDecoration(color: action.undone ? t.s2 : t.okSoft, borderRadius: BorderRadius.circular(99)),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              action.undone ? Icons.remove_shopping_cart_outlined : Icons.check_circle_rounded,
              size: 17,
              color: action.undone ? t.t3 : t.ok,
            ),
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                action.undone ? l10n.actionUndone(item) : l10n.actionAdded(item),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: action.undone ? t.t3 : t.tx,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            if (!action.undone)
              TextButton(
                onPressed: onUndo,
                style: TextButton.styleFrom(
                  foregroundColor: t.brand,
                  visualDensity: VisualDensity.compact,
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                ),
                child: Text(l10n.undo),
              )
            else
              const SizedBox(width: 8),
          ],
        ),
      ),
    );
  }
}

class _TypingBubble extends StatefulWidget {
  const _TypingBubble();

  @override
  State<_TypingBubble> createState() => _TypingBubbleState();
}

class _TypingBubbleState extends State<_TypingBubble> with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 1100))..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return _AssistantBubble(
      maxWidth: 120,
      child: Semantics(
        label: AppLocalizations.of(context).assistantTyping,
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, _) => Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (var i = 0; i < 3; i++) ...[
                Builder(
                  builder: (context) {
                    final phase = (_controller.value - i * .18) % 1.0;
                    final lift = phase < .5 ? phase * 2 : (1 - phase) * 2;
                    return Transform.translate(
                      offset: Offset(0, -4 * lift),
                      child: Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(color: Color.lerp(t.t3, t.brand, lift), shape: BoxShape.circle),
                      ),
                    );
                  },
                ),
                if (i < 2) const SizedBox(width: 5),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _InputBar extends StatelessWidget {
  const _InputBar({
    required this.controller,
    required this.enabled,
    required this.voice,
    required this.onSend,
    required this.onVoiceStart,
    required this.onVoiceEnd,
    required this.onVoiceTap,
  });

  final TextEditingController controller;
  final bool enabled;
  final VoiceState voice;
  final ValueChanged<String?> onSend;
  final VoidCallback onVoiceStart;
  final VoidCallback onVoiceEnd;
  final VoidCallback onVoiceTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final t = context.tokens;
    final theme = Theme.of(context);
    return GlassCard(
      radius: 28,
      borderColor: voice.listening ? t.accent2 : null,
      padding: const EdgeInsetsDirectional.fromSTEB(16, 4, 6, 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: voice.listening
                ? Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    child: Text(
                      voice.text.isEmpty ? l10n.listening : voice.text,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyLarge?.copyWith(color: voice.text.isEmpty ? t.t3 : t.tx),
                    ),
                  )
                : TextField(
                    controller: controller,
                    minLines: 1,
                    maxLines: 4,
                    maxLength: 1000,
                    textInputAction: TextInputAction.send,
                    onSubmitted: enabled ? (_) => onSend(null) : null,
                    decoration: InputDecoration(
                      hintText: l10n.assistantInputHint,
                      hintStyle: TextStyle(color: t.t3),
                      border: InputBorder.none,
                      counterText: '',
                    ),
                  ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 4),
            // Empty field → hold-to-talk mic; typed text → send.
            child: ValueListenableBuilder(
              valueListenable: controller,
              builder: (context, value, _) {
                final showMic = value.text.trim().isEmpty || voice.listening;
                if (!showMic) {
                  return _RoundAction(
                    tooltip: l10n.send,
                    icon: Icons.arrow_upward_rounded,
                    enabled: enabled,
                    onTap: () => onSend(null),
                  );
                }
                return GestureDetector(
                  onLongPressStart: enabled ? (_) => onVoiceStart() : null,
                  onLongPressEnd: enabled ? (_) => onVoiceEnd() : null,
                  child: _RoundAction(
                    // A Tooltip would steal the long press, so label it instead.
                    withTooltip: false,
                    tooltip: l10n.voiceTooltip,
                    icon: voice.listening ? Icons.graphic_eq_rounded : Icons.mic_rounded,
                    enabled: enabled,
                    big: voice.listening,
                    onTap: onVoiceTap,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _RoundAction extends StatelessWidget {
  const _RoundAction({
    required this.tooltip,
    required this.icon,
    required this.enabled,
    required this.onTap,
    this.big = false,
    this.withTooltip = true,
  });

  final String tooltip;
  final IconData icon;
  final bool enabled;
  final VoidCallback onTap;
  final bool big;
  final bool withTooltip;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final size = big ? 54.0 : 44.0;
    final button = AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: enabled
            ? LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [t.accent1, t.accent2])
            : null,
        color: enabled ? null : t.s2,
        boxShadow: big ? [BoxShadow(color: t.accent2.withValues(alpha: .45), blurRadius: 18, spreadRadius: 4)] : null,
      ),
      child: Material(
        type: MaterialType.transparency,
        shape: const CircleBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: enabled ? onTap : null,
          child: Icon(icon, color: enabled ? t.onAccent : t.t3),
        ),
      ),
    );
    return withTooltip
        ? Tooltip(message: tooltip, child: button)
        : Semantics(button: true, label: tooltip, child: button);
  }
}

/// Follow-up questions under the latest reply, sent with one tap.
class _QuickReplies extends StatelessWidget {
  const _QuickReplies({required this.onTap});

  final ValueChanged<String> onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final t = context.tokens;
    final replies = [l10n.quickOffers, l10n.quickCheaper, l10n.quickNearestBranch];
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Wrap(
        spacing: 6,
        runSpacing: 6,
        children: [
          for (final reply in replies)
            ActionChip(
              label: Text(reply),
              avatar: Icon(Icons.north_west_rounded, size: 14, color: t.brand),
              onPressed: () => onTap(reply),
              backgroundColor: t.pop,
              side: BorderSide(color: t.bd2),
              shape: const StadiumBorder(),
              labelStyle: Theme.of(context).textTheme.labelLarge?.copyWith(color: t.tx),
            ),
        ],
      ),
    );
  }
}
