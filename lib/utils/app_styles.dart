import 'package:flutter/material.dart';
import 'package:in_and_out_20_min_adventure/utils/app_colors.dart';

abstract class AppStyles {
  static const TextStyle settingsSectionTitle = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle characterCardId = TextStyle(
    color: AppColors.white,
    fontWeight: FontWeight.w900,
    fontStyle: FontStyle.italic,
    fontSize: 17,
  );

  static const TextStyle characterCardMetaStrong = TextStyle(
    color: AppColors.white,
    fontWeight: FontWeight.w900,
    fontStyle: FontStyle.italic,
    letterSpacing: 0.48,
    fontSize: 17,
  );

  static const TextStyle characterCardMetaWide = TextStyle(
    color: AppColors.white,
    fontWeight: FontWeight.w900,
    fontStyle: FontStyle.italic,
    letterSpacing: 0.55,
    fontSize: 17,
  );

  static const TextStyle characterCardLocation = TextStyle(
    color: AppColors.white,
    fontWeight: FontWeight.w900,
    fontStyle: FontStyle.italic,
    letterSpacing: 0.55,
    fontSize: 15,
  );

  static const TextStyle characterStatusBadge = TextStyle(
    color: AppColors.white,
    fontWeight: FontWeight.bold,
    fontSize: 12,
    letterSpacing: 1.1,
  );
}
