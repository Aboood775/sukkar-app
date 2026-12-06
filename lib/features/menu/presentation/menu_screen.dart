import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/coming_soon_view.dart';
import '../../../l10n/gen/app_localizations.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context).navMenu)),
      body: const ComingSoonView(icon: Icons.restaurant_menu),
    );
  }
}
