import 'package:flutter/material.dart';
import 'package:in_and_out_20_min_adventure/l10n/generated/app_localizations.dart';

class ErrorView extends StatelessWidget {
  final VoidCallback? onRetry;
  const ErrorView({super.key, this.onRetry});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(l10n.errorFetchData),
          if (onRetry != null)
            ElevatedButton(onPressed: onRetry, child: Text(l10n.retry)),
        ],
      ),
    );
  }
}
