import 'package:flutter/material.dart';

class CharacterStatusBadge extends StatelessWidget {
  final String status;

  const CharacterStatusBadge({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    Color bgColor;
    Color textColor = Colors.white;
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
      child: Text(
        label,
        style: TextStyle(
          color: textColor,
          fontWeight: FontWeight.bold,
          fontSize: 12,
          letterSpacing: 1.1,
        ),
      ),
    );
  }
}
