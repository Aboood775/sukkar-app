import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/coming_soon_view.dart';
import '../../../l10n/gen/app_localizations.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) =>
      ComingSoonView(icon: Icons.receipt_long_rounded, title: AppLocalizations.of(context).navOrders);
}
