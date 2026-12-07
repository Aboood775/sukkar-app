import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/router.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../auth/presentation/auth_providers.dart';

/// Cream of the logo card; matches the native launch background so the
/// hand-over from the OS splash is seamless.
const splashCream = Color(0xFFF6ECDD);

/// Opening screen: the Sukkar logo eases in, a gold shine sweeps across it,
/// then the app moves on to sign in (or Home when already signed in).
class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  static const duration = Duration(milliseconds: 2600);
  static const logoAsset = 'assets/images/sukkar_mark.png';

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(vsync: this, duration: SplashScreen.duration)
    ..addStatusListener((status) {
      if (status == AnimationStatus.completed) _moveOn();
    })
    ..forward();

  late final _appear = CurvedAnimation(parent: _controller, curve: const Interval(0, .4, curve: Curves.easeOut));
  late final _pop = CurvedAnimation(parent: _controller, curve: const Interval(0, .45, curve: Curves.easeOutBack));
  late final _shine = CurvedAnimation(parent: _controller, curve: const Interval(.4, .8, curve: Curves.easeInOut));
  late final _note = CurvedAnimation(parent: _controller, curve: const Interval(.55, .8, curve: Curves.easeOut));

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    precacheImage(const AssetImage(SplashScreen.logoAsset), context);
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

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final size = MediaQuery.sizeOf(context).shortestSide * .62;

    return Scaffold(
      backgroundColor: splashCream,
      body: Stack(
        children: [
          Center(
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, child) => Opacity(
                opacity: _appear.value,
                child: Transform.scale(scale: .82 + .18 * _pop.value, child: child),
              ),
              child: SizedBox.square(
                dimension: size,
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
                        colors: const [Color(0x00FFFFFF), Color(0x66FFF4D6), Color(0x00FFFFFF)],
                        stops: const [.35, .5, .65],
                      ).createShader(rect);
                    },
                    child: child,
                  ),
                  child: Image.asset(SplashScreen.logoAsset, fit: BoxFit.contain, semanticLabel: l10n.appTitle),
                ),
              ),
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
