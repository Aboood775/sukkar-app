import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/router.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../auth/presentation/auth_providers.dart';

/// Flat cream behind the logo; matches the native launch background and the
/// icon so the hand-over from the OS splash is seamless.
const splashCream = Color(0xFFF8F0E2);

/// One diacritic of "سكّر", drawn as a full-canvas layer, and where it sits.
class _Mark {
  const _Mark(this.asset, this.center, this.from, this.turn, this.interval);

  final String asset;

  /// Centre of the mark on the logo canvas (0..1), its landing spot.
  final Offset center;

  /// Where it flies in from, in logo widths relative to its landing spot.
  final Offset from;

  /// Spin (radians) it unwinds while flying in.
  final double turn;
  final Interval interval;
}

/// Opening screen: the letters of سكر fade in, the shadda and the damma fly
/// in from far away and land on their letters, a gold shine sweeps across,
/// then the app moves on to sign in (or Home when already signed in).
class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  static const duration = Duration(milliseconds: 3000);
  static const baseAsset = 'assets/images/splash/base.png';

  static const marks = [
    _Mark('assets/images/splash/shadda.png', Offset(.3838, .2844), Offset(-1.1, -1.7), -2.4,
        Interval(.22, .58, curve: Curves.easeOutBack)),
    _Mark('assets/images/splash/damma.png', Offset(.7055, .3577), Offset(1.1, -1.6), 2.0,
        Interval(.4, .76, curve: Curves.easeOutBack)),
  ];

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(vsync: this, duration: SplashScreen.duration)
    ..addStatusListener((status) {
      if (status == AnimationStatus.completed) _moveOn();
    })
    ..forward();

  late final _appear = CurvedAnimation(parent: _controller, curve: const Interval(0, .28, curve: Curves.easeOut));
  late final _shine = CurvedAnimation(parent: _controller, curve: const Interval(.76, .98, curve: Curves.easeInOut));
  late final _note = CurvedAnimation(parent: _controller, curve: const Interval(.6, .85, curve: Curves.easeOut));
  late final _marks = [
    for (final mark in SplashScreen.marks) CurvedAnimation(parent: _controller, curve: mark.interval),
  ];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    precacheImage(const AssetImage(SplashScreen.baseAsset), context);
    for (final mark in SplashScreen.marks) {
      precacheImage(AssetImage(mark.asset), context);
    }
  }

  void _moveOn() {
    if (!mounted) return;
    context.go(ref.read(isSignedInProvider) ? AppRoutes.home : AppRoutes.auth);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _flyingMark(_Mark mark, Animation<double> t, double size) {
    final image = Image.asset(mark.asset, width: size, height: size, fit: BoxFit.contain);
    final origin = Alignment(mark.center.dx * 2 - 1, mark.center.dy * 2 - 1);
    return AnimatedBuilder(
      animation: t,
      builder: (context, child) {
        final p = t.value; // 0 = far away, 1 = on its letter (overshoots a little).
        final away = 1 - p;
        return Opacity(
          opacity: (p * 2.5).clamp(0.0, 1.0),
          child: Transform.translate(
            offset: mark.from * size * away,
            child: Transform.rotate(
              angle: mark.turn * away,
              alignment: origin,
              child: Transform.scale(scale: 1 + 2.2 * away.clamp(0.0, 1.0), alignment: origin, child: child),
            ),
          ),
        );
      },
      child: image,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final size = MediaQuery.sizeOf(context).shortestSide * .92;

    final logo = SizedBox.square(
      dimension: size,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          FadeTransition(
            opacity: _appear,
            child: ScaleTransition(
              scale: Tween(begin: .92, end: 1.0).animate(_appear),
              child: Image.asset(SplashScreen.baseAsset, width: size, height: size, semanticLabel: l10n.appTitle),
            ),
          ),
          for (var i = 0; i < SplashScreen.marks.length; i++) _flyingMark(SplashScreen.marks[i], _marks[i], size),
        ],
      ),
    );

    return Scaffold(
      backgroundColor: splashCream,
      body: Stack(
        children: [
          Center(
            child: AnimatedBuilder(
              animation: _shine,
              builder: (context, child) => ShaderMask(
                blendMode: BlendMode.srcATop,
                shaderCallback: (rect) {
                  // A soft diagonal band of light travelling across the logo.
                  final x = -1.0 + 3.0 * _shine.value;
                  return LinearGradient(
                    begin: Alignment(x - 1, -1),
                    end: Alignment(x + 1, 1),
                    colors: const [Color(0x00FFFFFF), Color(0x55FFF4D6), Color(0x00FFFFFF)],
                    stops: const [.38, .5, .62],
                  ).createShader(rect);
                },
                child: child,
              ),
              child: logo,
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 36,
            child: SafeArea(
              child: FadeTransition(
                opacity: _note,
                child: Text(
                  l10n.conceptNote,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(color: const Color(0xFF9A7B4F)),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
