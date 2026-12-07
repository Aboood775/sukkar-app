import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/router.dart';
import '../../../app/theme.dart';
import '../../../core/errors/error_message.dart';
import '../../../core/utils/localized.dart';
import '../../../core/utils/price_format.dart';
import '../../../core/widgets/form_fields.dart';
import '../../../core/widgets/glass.dart';
import '../../../core/widgets/pill_button.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../branches/data/supabase_branches_repository.dart';
import '../../branches/domain/branch.dart';
import '../../cart/presentation/cart_providers.dart';
import 'widgets/card_brand_badges.dart';
import '../../profile/presentation/profile_providers.dart';
import '../domain/checkout.dart';
import 'checkout_providers.dart';

class CheckoutScreen extends ConsumerStatefulWidget {
  const CheckoutScreen({super.key});

  @override
  ConsumerState<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends ConsumerState<CheckoutScreen> {
  late final _address = TextEditingController(text: ref.read(checkoutFormProvider).address);
  late final _notes = TextEditingController(text: ref.read(checkoutFormProvider).notes);

  /// Validation messages show only after the first attempt to continue.
  bool _showErrors = false;

  @override
  void initState() {
    super.initState();
    _prefillAddress();
  }

  /// Starts an empty delivery address from the profile's saved one.
  Future<void> _prefillAddress() async {
    if (_address.text.trim().isNotEmpty) return;
    final saved = (await ref.read(myProfileProvider.future))?.defaultAddress?.trim() ?? '';
    if (!mounted || saved.isEmpty || _address.text.trim().isNotEmpty) return;
    _address.text = saved;
    ref.read(checkoutFormProvider.notifier).setAddress(saved);
  }

  @override
  void dispose() {
    _address.dispose();
    _notes.dispose();
    super.dispose();
  }

  Future<void> _review() async {
    final form = ref.read(checkoutFormProvider);
    if (!form.isComplete) {
      setState(() => _showErrors = true);
      return;
    }
    ref.read(placeOrderProvider.notifier).reset();
    final order = await showModalBottomSheet<PlacedOrder>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const _ConfirmOrderSheet(),
    );
    if (order != null && mounted) context.go(AppRoutes.orderPlaced(order.id));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final t = context.tokens;
    final theme = Theme.of(context);
    final form = ref.watch(checkoutFormProvider);
    final formNotifier = ref.read(checkoutFormProvider.notifier);
    final branches = ref.watch(branchesProvider);
    final subtotal = ref.watch(cartSubtotalProvider);
    final missing = _showErrors ? form.missing : const <CheckoutField>{};
    final selectedBranch = branches.value?.where((b) => b.id == form.branchId).firstOrNull;

    return Scaffold(
      body: AppBackground(
        glowStrength: .6,
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(18, 6, 18, 8),
                child: Row(
                  children: [
                    RoundIconButton(
                      icon: Icons.arrow_back_rounded,
                      tooltip: l10n.back,
                      onPressed: () => context.canPop() ? context.pop() : context.go(AppRoutes.cart),
                    ),
                    const SizedBox(width: 12),
                    Expanded(child: Text(l10n.checkout, style: theme.textTheme.displaySmall?.copyWith(fontSize: 28))),
                  ],
                ),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(18, 6, 18, 24),
                  children: [
                    _OrderTypeSwitch(value: form.type, onChanged: formNotifier.setType),

                    FieldLabel(text: l10n.branch),
                    GlassCard(
                      radius: 22,
                      borderColor: missing.contains(CheckoutField.branch) ? t.error : null,
                      onTap: () async {
                        final picked = await showModalBottomSheet<Branch>(
                          context: context,
                          backgroundColor: Colors.transparent,
                          isScrollControlled: true,
                          builder: (_) => _BranchPicker(selectedId: form.branchId),
                        );
                        if (picked != null) formNotifier.setBranch(picked.id);
                      },
                      child: Row(
                        children: [
                          IconSquare(icon: Icons.storefront_outlined),
                          const SizedBox(width: 12),
                          Expanded(
                            child: selectedBranch == null
                                ? Text(
                                    l10n.chooseBranch,
                                    style: theme.textTheme.bodyLarge?.copyWith(
                                      color: missing.contains(CheckoutField.branch) ? t.error : t.t3,
                                    ),
                                  )
                                : Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        context.pick(selectedBranch.nameAr, selectedBranch.nameEn),
                                        style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
                                      ),
                                      Text(selectedBranch.address, style: theme.textTheme.bodySmall),
                                    ],
                                  ),
                          ),
                          Icon(Icons.chevron_right_rounded, color: t.t3),
                        ],
                      ),
                    ),

                    if (form.type == OrderType.delivery) ...[
                      FieldLabel(text: l10n.deliveryAddress),
                      GlassTextField(
                        controller: _address,
                        icon: Icons.home_outlined,
                        hint: l10n.addressHint,
                        onChanged: formNotifier.setAddress,
                        error: missing.contains(CheckoutField.address) ? l10n.addressRequired : null,
                        maxLines: 2,
                      ),
                    ],

                    FieldLabel(text: l10n.notes),
                    GlassTextField(
                      controller: _notes,
                      icon: Icons.edit_note_rounded,
                      hint: l10n.notesHint,
                      onChanged: formNotifier.setNotes,
                    ),

                    FieldLabel(text: l10n.payment),
                    GlassCard(
                      radius: 22,
                      borderColor: t.brand,
                      child: Row(
                        children: [
                          IconSquare(icon: Icons.payments_outlined),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              form.type == OrderType.delivery ? l10n.cashOnDelivery : l10n.cashAtPickup,
                              style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
                            ),
                          ),
                          Icon(Icons.check_circle_rounded, color: t.ok),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    // Card payment: shown for the look, not active yet.
                    GlassCard(
                      radius: 22,
                      onTap: () => ScaffoldMessenger.of(context)
                        ..hideCurrentSnackBar()
                        ..showSnackBar(SnackBar(content: Text(l10n.cardSoonMessage))),
                      child: Opacity(
                        opacity: .75,
                        child: Row(
                          children: [
                            IconSquare(icon: Icons.credit_card_rounded),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Flexible(
                                        child: Text(
                                          l10n.payByCard,
                                          overflow: TextOverflow.ellipsis,
                                          style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                        decoration: BoxDecoration(
                                          color: t.warmSoft,
                                          borderRadius: BorderRadius.circular(99),
                                        ),
                                        child: Text(
                                          l10n.cardSoon,
                                          style: theme.textTheme.labelSmall?.copyWith(
                                            color: t.warm,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  const CardBrandBadges(),
                                ],
                              ),
                            ),
                            Icon(Icons.radio_button_off_rounded, color: t.t3),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(18, 0, 18, 14),
                child: PillButton(
                  big: true,
                  expand: true,
                  label: l10n.reviewOrder,
                  trailing: formatPrice(l10n, subtotal),
                  onPressed: ref.watch(cartProvider).isEmpty ? null : _review,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OrderTypeSwitch extends StatelessWidget {
  const _OrderTypeSwitch({required this.value, required this.onChanged});

  final OrderType value;
  final ValueChanged<OrderType> onChanged;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final l10n = AppLocalizations.of(context);
    Widget option(OrderType type, IconData icon, String label) {
      final selected = value == type;
      return Expanded(
        child: Semantics(
          selected: selected,
          button: true,
          child: Material(
            color: selected ? t.pop : Colors.transparent,
            elevation: selected ? 1 : 0,
            shadowColor: t.bd2,
            borderRadius: BorderRadius.circular(12),
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () => onChanged(type),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 11),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(icon, size: 19, color: selected ? t.brand : t.t3),
                    const SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.labelLarge
                            ?.copyWith(color: selected ? t.brand : t.t3, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: t.s2,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: t.bd),
      ),
      child: Row(
        children: [
          option(OrderType.delivery, Icons.delivery_dining_outlined, l10n.orderTypeDelivery),
          option(OrderType.pickup, Icons.storefront_outlined, l10n.orderTypePickup),
        ],
      ),
    );
  }
}

class _BranchPicker extends ConsumerWidget {
  const _BranchPicker({required this.selectedId});

  final String? selectedId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tokens;
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final branches = ref.watch(branchesProvider);

    return _SheetFrame(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(l10n.chooseBranch, style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600)),
              ),
              TextButton.icon(
                onPressed: () async {
                  final navigator = Navigator.of(context);
                  final picked = await context.push<Branch>(AppRoutes.branchesPick);
                  if (picked != null) navigator.pop(picked);
                },
                icon: const Icon(Icons.map_outlined, size: 18),
                label: Text(l10n.chooseOnMap),
              ),
            ],
          ),
          const SizedBox(height: 12),
          switch (branches) {
            AsyncData(:final value) => Flexible(
              child: ListView.separated(
                shrinkWrap: true,
                itemCount: value.length,
                separatorBuilder: (_, _) => Divider(height: 1, color: t.bd),
                itemBuilder: (context, index) {
                  final branch = value[index];
                  final selected = branch.id == selectedId;
                  return ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 4),
                    leading: Icon(
                      selected ? Icons.radio_button_checked_rounded : Icons.radio_button_off_rounded,
                      color: selected ? t.brand : t.t3,
                    ),
                    title: Text(
                      context.pick(branch.nameAr, branch.nameEn),
                      style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(
                      '${context.pick(branch.cityAr, branch.cityEn)} · ${branch.address}',
                      style: theme.textTheme.bodySmall,
                    ),
                    onTap: () => Navigator.of(context).pop(branch),
                  );
                },
              ),
            ),
            AsyncError(:final error) => Padding(
              padding: const EdgeInsets.all(16),
              child: Text(errorMessage(l10n, error), style: TextStyle(color: t.error)),
            ),
            _ => const Padding(
              padding: EdgeInsets.all(24),
              child: Center(child: CircularProgressIndicator()),
            ),
          },
        ],
      ),
    );
  }
}

/// Wakel-style bottom sheet container: rounded pop surface + grabber.
class _SheetFrame extends StatelessWidget {
  const _SheetFrame({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return SafeArea(
      child: Container(
        margin: const EdgeInsets.all(8),
        constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * .8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(36),
          boxShadow: const [
            BoxShadow(color: Color(0x55000000), blurRadius: 40, offset: Offset(0, -10), spreadRadius: -10),
          ],
        ),
        // A Material surface so list tiles and buttons inside show ink.
        child: Material(
          color: t.pop,
          borderRadius: BorderRadius.circular(36),
          clipBehavior: Clip.antiAlias,
          child: Padding(padding: const EdgeInsets.fromLTRB(18, 10, 18, 18), child: _sheetBody(t)),
        ),
      ),
    );
  }

  Widget _sheetBody(AppTokens t) => Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Center(
        child: Container(
          width: 38,
          height: 5,
          margin: const EdgeInsets.only(bottom: 14),
          decoration: BoxDecoration(color: t.t4, borderRadius: BorderRadius.circular(99)),
        ),
      ),
      Flexible(child: child),
    ],
  );
}

/// The "approval" step: everything the order will contain, then confirm.
class _ConfirmOrderSheet extends ConsumerWidget {
  const _ConfirmOrderSheet();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tokens;
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final form = ref.watch(checkoutFormProvider);
    final lines = ref.watch(cartProvider);
    final subtotal = ref.watch(cartSubtotalProvider);
    final count = ref.watch(cartCountProvider);
    final branch = ref.watch(branchesProvider).value?.where((b) => b.id == form.branchId).firstOrNull;
    final placing = ref.watch(placeOrderProvider);
    final busy = placing.isLoading;
    final branchName = branch == null ? '' : context.pick(branch.nameAr, branch.nameEn);

    final error = switch (placing) {
      AsyncError(error: CheckoutException(:final failure)) => switch (failure) {
        CheckoutFailure.itemUnavailable => l10n.errorItemUnavailable,
        CheckoutFailure.session => l10n.errorSignInDisabled,
        _ => l10n.errorPlaceOrder,
      },
      AsyncError(:final error) => errorMessage(l10n, error),
      _ => null,
    };

    return _SheetFrame(
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TagRow(
              icon: Icons.shopping_bag_rounded,
              label: l10n.confirmYourOrder,
              meta: form.type == OrderType.delivery ? l10n.orderTypeDelivery : l10n.orderTypePickup,
            ),
            const SizedBox(height: 12),
            Text(
              form.type == OrderType.delivery
                  ? l10n.orderSummaryTitle(l10n.cartItemsCount(count), form.address.trim())
                  : l10n.orderSummaryPickupTitle(l10n.cartItemsCount(count), branchName),
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w600,
                height: 1.35,
                letterSpacing: -.4,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: t.mono,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: t.bd),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(child: Text(l10n.orderDetails, style: theme.textTheme.bodySmall)),
                      Text(branchName, style: theme.textTheme.bodySmall),
                    ],
                  ),
                  const SizedBox(height: 6),
                  for (final line in lines)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 3),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              [
                                    context.pick(line.nameAr, line.nameEn),
                                    ?context.pickOrNull(line.optionNameAr, line.optionNameEn),
                                  ].join(' · ') +
                                  (line.quantity > 1 ? ' × ${line.quantity}' : ''),
                              style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w500),
                            ),
                          ),
                          Text(
                            formatPrice(l10n, line.lineTotal),
                            style: theme.textTheme.bodyMedium?.copyWith(color: t.t2),
                          ),
                        ],
                      ),
                    ),
                  Divider(height: 18, color: t.bd2),
                  Row(
                    children: [
                      Expanded(child: Text(l10n.total, style: theme.textTheme.titleMedium)),
                      Text(
                        formatPrice(l10n, subtotal),
                        style: theme.textTheme.titleMedium?.copyWith(color: t.brand, fontWeight: FontWeight.w700),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Icon(Icons.payments_outlined, size: 15, color: t.t3),
                      const SizedBox(width: 6),
                      Text(
                        form.type == OrderType.delivery ? l10n.cashOnDelivery : l10n.cashAtPickup,
                        style: theme.textTheme.bodySmall,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            if (error != null) ...[
              const SizedBox(height: 12),
              Text(error, style: theme.textTheme.bodyMedium?.copyWith(color: t.error)),
            ],
            const SizedBox(height: 14),
            PillButton(
              big: true,
              expand: true,
              icon: busy ? null : Icons.check_circle_rounded,
              label: busy ? l10n.placingOrder : l10n.confirmOrder,
              onPressed: busy
                  ? null
                  : () async {
                      final order = await ref.read(placeOrderProvider.notifier).submit();
                      if (order != null && context.mounted) Navigator.of(context).pop(order);
                    },
            ),
            const SizedBox(height: 8),
            PillButton(
              expand: true,
              variant: PillVariant.neutral,
              label: l10n.editCart,
              onPressed: busy ? null : () => Navigator.of(context).pop(),
            ),
          ],
        ),
      ),
    );
  }
}
