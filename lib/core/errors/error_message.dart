import '../../l10n/gen/app_localizations.dart';

/// Turns any error into a short, user-facing message.
String errorMessage(AppLocalizations l10n, Object error) {
  final text = error.toString();
  const networkHints = [
    'SocketException',
    'ClientException',
    'Failed host lookup',
    'Connection refused',
    'Network is unreachable',
    'XMLHttpRequest error',
    'TimeoutException',
  ];
  if (networkHints.any(text.contains)) return l10n.errorNetwork;
  return l10n.errorGeneric;
}
