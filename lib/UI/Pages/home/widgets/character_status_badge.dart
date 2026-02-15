import 'package:flutter/material.dart';
import 'package:in_and_out_20_min_adventure/utils/app_styles.dart';

class CharacterStatusBadge extends StatelessWidget {
  final String status;

  const CharacterStatusBadge({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    Color bgColor;
    String label;

    switch (status.toLowerCase()) {
      case 'alive':
        bgColor = Colors.green;
        label = 'ALIVE';
        break;
      case 'dead':
        bgColor = Colors.red;
        label = 'DEAD';
        break;
      default:
        bgColor = Colors.grey;
        label = 'UNKNOWN';
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(label, style: AppStyles.characterStatusBadge),
    );
  }
}
