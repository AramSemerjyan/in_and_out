import 'package:flutter/material.dart';
import 'package:in_and_out_20_min_adventure/l10n/generated/app_localizations.dart';

class EmptyDataView extends StatelessWidget {
  final VoidCallback? onRetry;

  const EmptyDataView({super.key, this.onRetry});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(l10n.noDataAvailable),
          if (onRetry != null) ...[
            const SizedBox(height: 16),
            ElevatedButton(onPressed: onRetry, child: Text(l10n.retry)),
          ],
        ],
      ),
    );
  }
}
