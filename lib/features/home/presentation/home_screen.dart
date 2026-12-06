import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/coming_soon_view.dart';
import '../../../l10n/gen/app_localizations.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context).appTitle)),
      body: const ComingSoonView(icon: Icons.cake_outlined),
    );
  }
}
