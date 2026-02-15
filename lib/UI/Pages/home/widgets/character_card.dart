import 'package:flutter/material.dart';
import 'package:in_and_out_20_min_adventure/UI/Pages/home/widgets/character_status_badge.dart';
import 'package:in_and_out_20_min_adventure/l10n/generated/app_localizations.dart';
import 'package:in_and_out_20_min_adventure/utils/app_colors.dart';
import 'package:in_and_out_20_min_adventure/utils/app_styles.dart';

import '../../../../models/character_model.dart';
import 'char_card_image_clipper.dart';
import 'fav_icon_button.dart';

class CharacterCard extends StatelessWidget {
  final CharacterModel character;
  final bool isFavorite;
  final VoidCallback? onFavoriteToggle;

  late final palette = _CardPalette.fromCharacter(character);

  CharacterCard({
    super.key,
    required this.character,
    this.isFavorite = false,
    this.onFavoriteToggle,
  });

  String _buildNameLabel(AppLocalizations l10n) {
    final label = character.name.trim();
    if (label.isEmpty) {
      return l10n.nameUnknown;
    }
    return label.toUpperCase();
  }

  Widget _buildAvatar() {
    return ClipPath(
      clipper: const CardWindowClipper(),
      child: Stack(
        fit: StackFit.expand,
        children: <Widget>[
          const ColoredBox(color: AppColors.white),
          Image.network(
            character.image,
            fit: BoxFit.cover,
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) {
                return child;
              }
              return Center(
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  color: palette.frameStart,
                ),
              );
            },
            errorBuilder: (_, _, _) => ColoredBox(
              color: AppColors.white,
              child: Icon(Icons.person, size: 52, color: palette.frameStart),
            ),
          ),
          Positioned(
            right: 5,
            bottom: 5,
            child: Container(
              width: 40,
              height: 40,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: palette.badge,
                border: Border.all(
                  color: AppColors.white.withValues(alpha: 0.88),
                  width: 1.6,
                ),
              ),
              child: Text(
                character.id.toString(),
                style: AppStyles.characterCardId,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPictureStack() {
    return LayoutBuilder(
      builder: (_, constraints) {
        return Stack(
          children: [
            _buildAvatar(),
            Positioned(
              child: SizedBox(
                width: (constraints.maxWidth / 2) - 20,
                child: Text(
                  character.species.toUpperCase(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppStyles.characterCardMetaWide,
                ),
              ),
            ),
            Positioned(
              bottom: 0,
              child: SizedBox(
                width: (constraints.maxWidth / 2) - 30,
                child: Text(
                  character.gender.toUpperCase(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppStyles.characterCardMetaStrong,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildInfoText(String text) {
    return Text(
      text,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: AppStyles.characterCardLocation,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return AspectRatio(
      aspectRatio: 0.70,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          gradient: LinearGradient(
            colors: <Color>[palette.frameStart, palette.frameEnd],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          border: Border.all(color: palette.frameBorder, width: 2),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 5,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      _buildNameLabel(l10n),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppStyles.characterCardMetaStrong,
                    ),
                  ),
                  CharacterStatusBadge(status: character.status),
                  AnimatedFavoriteIconButton(
                    isFavorite: isFavorite,
                    onPressed: onFavoriteToggle,
                  ),
                ],
              ),
              Expanded(child: _buildPictureStack()),
              _buildInfoText(l10n.originLabel(character.origin.name)),
              _buildInfoText(l10n.locationLabel(character.location.name)),
            ],
          ),
        ),
      ),
    );
  }
}

class _CardPalette {
  const _CardPalette({
    required this.frameStart,
    required this.frameEnd,
    required this.frameBorder,
    required this.badge,
  });

  final Color frameStart;
  final Color frameEnd;
  final Color frameBorder;
  final Color badge;

  factory _CardPalette.fromCharacter(CharacterModel character) {
    final status = character.status.toLowerCase();

    if (status == 'dead') {
      return const _CardPalette(
        frameStart: AppColors.characterDeadFrameStart,
        frameEnd: AppColors.characterDeadFrameEnd,
        frameBorder: AppColors.characterDeadFrameBorder,
        badge: AppColors.characterDeadBadge,
      );
    }

    if (status == 'unknown') {
      return const _CardPalette(
        frameStart: AppColors.characterUnknownFrameStart,
        frameEnd: AppColors.characterUnknownFrameEnd,
        frameBorder: AppColors.characterUnknownFrameBorder,
        badge: AppColors.characterUnknownBadge,
      );
    }

    if (character.id.isEven) {
      return const _CardPalette(
        frameStart: AppColors.characterEvenFrameStart,
        frameEnd: AppColors.characterEvenFrameEnd,
        frameBorder: AppColors.characterEvenFrameBorder,
        badge: AppColors.characterEvenBadge,
      );
    }

    return const _CardPalette(
      frameStart: AppColors.characterDefaultFrameStart,
      frameEnd: AppColors.characterDefaultFrameEnd,
      frameBorder: AppColors.characterDefaultFrameBorder,
      badge: AppColors.characterDefaultBadge,
    );
  }
}
