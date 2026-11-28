import 'package:flutter/material.dart';

import '../config/api_config.dart';
import '../l10n/app_localizations.dart';

/// Lets the user point the app at their own DiaCare server.
Future<void> showServerSettingsDialog(BuildContext context) async {
  final l10n = AppLocalizations.of(context);
  final controller =
      TextEditingController(text: ApiConfig.serverOverride ?? '');
  String? error;

  await showDialog<void>(
    context: context,
    builder: (dialogContext) => StatefulBuilder(
      builder: (context, setState) => AlertDialog(
        title: Text(l10n.serverAddress),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.serverAddressHint),
            const SizedBox(height: 16),
            TextField(
              controller: controller,
              keyboardType: TextInputType.url,
              autocorrect: false,
              decoration: InputDecoration(
                hintText: 'http://192.168.1.20:8000',
                errorText: error,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              '${l10n.serverCurrent}: ${ApiConfig.baseUrl}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            TextButton(
              onPressed: () async {
                await ApiConfig.setServer('');
                if (dialogContext.mounted) Navigator.of(dialogContext).pop();
              },
              child: Text(l10n.serverUseDefault),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () async {
              final saved = await ApiConfig.setServer(controller.text);
              if (!dialogContext.mounted) return;
              if (saved) {
                Navigator.of(dialogContext).pop();
              } else {
                setState(() => error = l10n.serverAddressInvalid);
              }
            },
            child: Text(l10n.save),
          ),
        ],
      ),
    ),
  );
  controller.dispose();
}
