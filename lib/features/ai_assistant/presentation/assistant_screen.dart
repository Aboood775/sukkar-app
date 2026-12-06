import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/coming_soon_view.dart';
import '../../../l10n/gen/app_localizations.dart';

class AssistantScreen extends StatelessWidget {
  const AssistantScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context).navAssistant)),
      body: const ComingSoonView(icon: Icons.auto_awesome),
    );
  }
}
