import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/router.dart';
import '../../../app/theme.dart';
import '../../../core/utils/localized.dart';
import '../../../core/widgets/glass.dart';
import '../../../core/widgets/state_views.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../checkout/presentation/checkout_providers.dart';
import '../data/geolocator_location_repository.dart';
import '../data/supabase_branches_repository.dart';
import '../domain/branch.dart';
import '../domain/geo.dart';
import 'branch_details_sheet.dart';
import 'branches_providers.dart';

/// All branches on a map (OpenStreetMap tiles), nearest first.
/// With [pickMode] (opened from checkout) choosing a branch returns it.
class BranchesScreen extends ConsumerStatefulWidget {
  const BranchesScreen({super.key, this.pickMode = false});

  final bool pickMode;

  @override
  ConsumerState<BranchesScreen> createState() => _BranchesScreenState();
}

class _BranchesScreenState extends ConsumerState<BranchesScreen> {
  final _map = MapController();
  final _pages = PageController(viewportFraction: .86);
  String? _selectedId;
  bool _mapReady = false;

  /// Cairo, until branches or the person's location are known.
  static const _fallbackCenter = LatLng(30.0444, 31.2357);

  @override
  void initState() {
    super.initState();
    // Ask for the location once when the map opens (shows the OS prompt).
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && ref.read(userLocationProvider).value == null) _locate();
    });
  }

  @override
  void dispose() {
    _pages.dispose();
    _map.dispose();
    super.dispose();
  }

  Future<void> _locate() async {
    await ref.read(userLocationProvider.notifier).locate();
    if (!mounted) return;
    final location = ref.read(userLocationProvider);
    if (location case AsyncError(error: LocationException(:final failure))) {
      _showLocationProblem(failure);
      return;
    }
    // Nearest branch first: select it and frame it with the person.
    final nearby = await ref.read(nearbyBranchesProvider.future);
    final here = location.value;
    if (!mounted || nearby.isEmpty) return;
    _select(nearby.first.branch, nearby, animatePage: true);
    if (here != null && _mapReady) {
      _map.fitCamera(
        CameraFit.coordinates(
          coordinates: [here, nearby.first.branch.location],
          padding: const EdgeInsets.fromLTRB(60, 140, 60, 260),
          maxZoom: 15,
        ),
      );
    }
  }

  void _showLocationProblem(LocationFailure failure) {
    final l10n = AppLocalizations.of(context);
    final message = switch (failure) {
      LocationFailure.serviceDisabled => l10n.locationOff,
      LocationFailure.denied || LocationFailure.deniedForever => l10n.locationDenied,
      LocationFailure.unavailable => l10n.locationUnavailable,
    };
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        persist: false,
        duration: const Duration(seconds: 6),
        action: failure == LocationFailure.unavailable || failure == LocationFailure.denied
            ? null
            : SnackBarAction(
                label: l10n.openSettings,
                onPressed: () => ref.read(locationRepositoryProvider).openSettings(failure),
              ),
      ),
    );
  }

  void _select(Branch branch, List<NearbyBranch> list, {bool animatePage = false, bool moveMap = false}) {
    setState(() => _selectedId = branch.id);
    final index = list.indexWhere((n) => n.branch.id == branch.id);
    if (animatePage && index >= 0 && _pages.hasClients) {
      _pages.animateToPage(index, duration: const Duration(milliseconds: 350), curve: Curves.easeOutCubic);
    }
    if (moveMap && _mapReady) _map.move(branch.location, _map.camera.zoom < 13 ? 13 : _map.camera.zoom);
  }

  Future<void> _openDetails(NearbyBranch nearby) async {
    final picked = await showModalBottomSheet<Branch>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => BranchDetailsSheet(nearby: nearby, pickMode: widget.pickMode),
    );
    if (picked == null || !mounted) return;
    if (widget.pickMode) {
      context.pop(picked);
    } else {
      // "Order from this branch": remember it for checkout, then browse.
      ref.read(checkoutFormProvider.notifier).setBranch(picked.id);
      context.go(AppRoutes.menu);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final t = context.tokens;
    final theme = Theme.of(context);
    final nearby = ref.watch(nearbyBranchesProvider);
    final here = ref.watch(userLocationProvider);
    final tiles = ref.watch(mapTilesEnabledProvider);
    final dark = theme.brightness == Brightness.dark;
    final list = nearby.value ?? const <NearbyBranch>[];

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Positioned.fill(
            child: FlutterMap(
              mapController: _map,
              options: MapOptions(
                initialCenter: list.isEmpty ? _fallbackCenter : list.first.branch.location,
                initialZoom: 11,
                backgroundColor: t.bg,
                onMapReady: () => _mapReady = true,
                interactionOptions: const InteractionOptions(flags: InteractiveFlag.all & ~InteractiveFlag.rotate),
              ),
              children: [
                if (tiles)
                  // OpenStreetMap's own tiles (CARTO now needs an API key and
                  // watermarks keyless requests). Dark mode inverts them.
                  TileLayer(
                    urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                    userAgentPackageName: 'com.concept.elabd.elabd_concept',
                    tileBuilder: dark ? darkModeTileBuilder : null,
                  ),
                MarkerLayer(
                  markers: [
                    if (here.value case final LatLng me)
                      Marker(point: me, width: 26, height: 26, child: const _MeDot()),
                    for (final n in list)
                      Marker(
                        point: n.branch.location,
                        width: 52,
                        height: 52,
                        child: _BranchPin(
                          selected: n.branch.id == _selectedId,
                          label: context.pick(n.branch.nameAr, n.branch.nameEn),
                          onTap: () => _select(n.branch, list, animatePage: true, moveMap: true),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
          // Top bar
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(18, 6, 18, 0),
                child: Row(
                  children: [
                    RoundIconButton(
                      icon: Icons.arrow_back_rounded,
                      tooltip: l10n.back,
                      solid: true,
                      onPressed: () => context.canPop() ? context.pop() : context.go(AppRoutes.home),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _Solid(
                        radius: 99,
                        child: GlassCard(
                          radius: 99,
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                          child: Text(
                            l10n.branchesTitle,
                            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    here.isLoading
                        ? const SizedBox.square(
                            dimension: 44,
                            child: Padding(
                              padding: EdgeInsets.all(12),
                              child: CircularProgressIndicator(strokeWidth: 2.4),
                            ),
                          )
                        : RoundIconButton(
                            icon: Icons.my_location_rounded,
                            tooltip: l10n.locateMe,
                            solid: true,
                            onPressed: _locate,
                          ),
                  ],
                ),
              ),
            ),
          ),
          // Branch cards
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: SafeArea(
              top: false,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Padding(
                    padding: const EdgeInsetsDirectional.only(start: 18, bottom: 6),
                    child: Text(
                      '© OpenStreetMap contributors',
                      textDirection: TextDirection.ltr,
                      style: theme.textTheme.labelSmall?.copyWith(color: t.t3, fontSize: 10),
                    ),
                  ),
                  SizedBox(
                    height: 150,
                    child: switch (nearby) {
                      AsyncError(:final error) => ErrorView(
                        error: error,
                        onRetry: () => ref.invalidate(branchesProvider),
                      ),
                      _ when list.isEmpty => const LoadingView(),
                      _ => PageView.builder(
                        controller: _pages,
                        itemCount: list.length,
                        onPageChanged: (i) => _select(list[i].branch, list, moveMap: true),
                        itemBuilder: (context, i) => Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 5),
                          child: _BranchCard(
                            nearby: list[i],
                            nearest: i == 0 && list[i].km != null,
                            selected: list[i].branch.id == _selectedId,
                            onTap: () => _openDetails(list[i]),
                          ),
                        ),
                      ),
                    },
                  ),
                  const SizedBox(height: 14),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BranchCard extends StatelessWidget {
  const _BranchCard({required this.nearby, required this.nearest, required this.selected, required this.onTap});

  final NearbyBranch nearby;
  final bool nearest;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final t = context.tokens;
    final theme = Theme.of(context);
    final branch = nearby.branch;
    final open = branch.isOpenAt(DateTime.now());

    // Over the map the glass needs a solid surface, or streets show through.
    return _Solid(
      radius: 24,
      child: GlassCard(
        radius: 24,
        borderColor: selected ? t.brand : null,
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    context.pick(branch.nameAr, branch.nameEn),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
                  ),
                ),
                if (nearest) BranchBadge(label: l10n.nearestToYou, color: t.ok, background: t.okSoft),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              '${context.pick(branch.cityAr, branch.cityEn)} · ${branch.address}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodySmall?.copyWith(color: t.t2),
            ),
            const Spacer(),
            Row(
              children: [
                if (open != null)
                  BranchBadge(
                    label: open ? l10n.openNow : l10n.closedNow,
                    color: open ? t.ok : t.error,
                    background: open ? t.okSoft : t.error.withValues(alpha: .1),
                  ),
                const SizedBox(width: 8),
                const Spacer(),
                if (nearby.km case final km?)
                  Flexible(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.near_me_outlined, size: 16, color: t.brand),
                        const SizedBox(width: 4),
                        Flexible(
                          child: Text(
                            l10n.distanceKm(formatKm(km)),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.titleSmall?.copyWith(color: t.brand, fontWeight: FontWeight.w700),
                          ),
                        ),
                      ],
                    ),
                  ),
                const SizedBox(width: 8),
                Icon(Icons.chevron_right_rounded, color: t.t3),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// `1.4` under 10 km, whole numbers above.
String formatKm(double km) => km < 10 ? km.toStringAsFixed(1) : km.round().toString();

class BranchBadge extends StatelessWidget {
  const BranchBadge({super.key, required this.label, required this.color, required this.background});

  final String label;
  final Color color;
  final Color background;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
    decoration: BoxDecoration(color: background, borderRadius: BorderRadius.circular(99)),
    child: Text(
      label,
      style: Theme.of(context).textTheme.labelSmall?.copyWith(color: color, fontWeight: FontWeight.w700),
    ),
  );
}

class _BranchPin extends StatelessWidget {
  const _BranchPin({required this.selected, required this.label, required this.onTap});

  final bool selected;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final size = selected ? 48.0 : 36.0;
    return Center(
      child: Semantics(
        button: true,
        label: label,
        child: GestureDetector(
          onTap: onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            width: size,
            height: size,
            decoration: BoxDecoration(
              color: selected ? t.brand : t.pop,
              shape: BoxShape.circle,
              border: Border.all(color: selected ? t.pop : t.brand, width: 2.5),
              boxShadow: [
                BoxShadow(color: Colors.black.withValues(alpha: .22), blurRadius: 10, offset: const Offset(0, 4)),
              ],
            ),
            child: Icon(Icons.storefront_rounded, size: size * .5, color: selected ? t.onBrand : t.brand),
          ),
        ),
      ),
    );
  }
}

class _MeDot extends StatelessWidget {
  const _MeDot();

  @override
  Widget build(BuildContext context) => Container(
    decoration: BoxDecoration(
      color: const Color(0xFF2F80ED),
      shape: BoxShape.circle,
      border: Border.all(color: Colors.white, width: 3),
      boxShadow: [BoxShadow(color: const Color(0xFF2F80ED).withValues(alpha: .3), spreadRadius: 8)],
    ),
  );
}

/// Opaque page-coloured backing for glass cards that float over the map.
class _Solid extends StatelessWidget {
  const _Solid({required this.radius, required this.child});

  final double radius;
  final Widget child;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(color: context.tokens.pop, borderRadius: BorderRadius.circular(radius)),
    child: child,
  );
}
