import 'package:intl/intl.dart';

import '../../l10n/gen/app_localizations.dart';

final _amountFormat = NumberFormat('#,##0.##', 'en');

/// Formats an EGP amount: `120 ج.م` in Arabic, `EGP 120` in English.
String formatPrice(AppLocalizations l10n, num amount) =>
    l10n.priceAmount(_amountFormat.format(amount));
