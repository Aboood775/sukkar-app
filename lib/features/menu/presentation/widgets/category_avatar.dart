import 'package:material_ui/material_ui.dart';

import '../../../../core/utils/localized.dart';
import '../../../../core/widgets/app_network_image.dart';
import '../../domain/entities.dart';

/// Rounded category photo with its name underneath (home screen row).
class CategoryAvatar extends StatelessWidget {
  const CategoryAvatar({super.key, required this.category, required this.onTap});

  final Category category;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: SizedBox(
        width: 70,
        child: Column(
          children: [
            SizedBox.square(
              dimension: 58,
              child: AppNetworkImage(
                path: category.imageUrl,
                borderRadius: BorderRadius.circular(18),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              context.pick(category.nameAr, category.nameEn),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w700),
            ),
          ],
        ),
      ),
    );
  }
}
