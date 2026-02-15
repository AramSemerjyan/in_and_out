import 'package:flutter/material.dart';

class ErrorView extends StatelessWidget {
  final VoidCallback? onRetry;
  const ErrorView({super.key, this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('An error occurred while fetching data. Please try again.'),
          if (onRetry != null)
            ElevatedButton(
              onPressed: onRetry,
              child: const Text('Retry'),
            ),
        ],
      ),
    );
  }
}