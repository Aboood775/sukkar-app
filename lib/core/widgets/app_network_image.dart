import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';

import '../constants/app_config.dart';

/// Cached catalog image with a soft placeholder and an icon on failure.
class AppNetworkImage extends StatelessWidget {
  const AppNetworkImage({
    super.key,
    required this.path,
    this.fit = BoxFit.cover,
    this.borderRadius = BorderRadius.zero,
  });

  /// Absolute URL or a path relative to the image base URL.
  final String? path;
  final BoxFit fit;
  final BorderRadius borderRadius;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final url = AppConfig.imageUrl(path);
    final placeholder = ColoredBox(color: colors.surfaceContainerHighest);
    final fallback = ColoredBox(
      color: colors.surfaceContainerHighest,
      child: Center(child: Icon(Icons.cake_outlined, color: colors.outline)),
    );

    return ClipRRect(
      borderRadius: borderRadius,
      child: url == null
          ? fallback
          : CachedNetworkImage(
              imageUrl: url,
              fit: fit,
              fadeInDuration: const Duration(milliseconds: 200),
              placeholder: (_, _) => placeholder,
              errorWidget: (_, _, _) => fallback,
            ),
    );
  }
}
