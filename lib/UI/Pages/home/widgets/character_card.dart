import 'package:flutter/material.dart';
import 'package:in_and_out_20_min_adventure/UI/Pages/home/widgets/character_status_badge.dart';

import '../../../../models/character_model.dart';
import 'char_card_image_clipper.dart';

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
  String _teamLabel(CharacterModel character) {
    final type = character.type.trim();
    final species = character.species.trim();
    final fallback = character.status.trim();
    final raw = type.isNotEmpty
        ? type
        : species.isNotEmpty
        ? species
        : fallback.isNotEmpty
        ? fallback
        : 'Multiverse';
    return raw.toUpperCase();
  }

  String _buildNameLabel(CharacterModel character) {
    final label = character.name.trim();
    if (label.isEmpty) {
      return 'UNKNOWN';
    }
    return label.toUpperCase();
  }

  int _buildIdLabel(CharacterModel character) {
    if (character.id <= 99) {
      return character.id;
    }
    final compact = character.id % 100;
    if (compact == 0) {
      return 100;
    }
    return compact;
  }

  Widget _buildAvatar() {
    return ClipPath(
      clipper: const CardWindowClipper(),
      child: Stack(
        fit: StackFit.expand,
        children: <Widget>[
          const ColoredBox(color: Colors.white),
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
              color: Colors.white,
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
                  color: Colors.white.withValues(alpha: 0.88),
                  width: 1.6,
                ),
              ),
              child: Text(
                _buildIdLabel(character).toString(),
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                  fontStyle: FontStyle.italic,
                  fontSize: 22,
                  height: 1,
                ),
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
                  _teamLabel(character),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                    fontStyle: FontStyle.italic,
                    letterSpacing: 0.55,
                    fontSize: 17,
                  ),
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
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                    fontStyle: FontStyle.italic,
                    letterSpacing: 0.48,
                    fontSize: 17,
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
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
                      _buildNameLabel(character),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w900,
                        fontStyle: FontStyle.italic,
                        letterSpacing: 0.48,
                        fontSize: 17,
                      ),
                    ),
                  ),
                  CharacterStatusBadge(status: character.status),
                  IconButton(
                    onPressed: onFavoriteToggle,
                    icon: Icon(
                      isFavorite ? Icons.favorite : Icons.favorite_border,
                      color: isFavorite ? Colors.red : Colors.white,
                    ),
                  ),
                ],
              ),
              Expanded(child: _buildPictureStack()),
              Text(
                'Origin: ${character.origin.name}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                  fontStyle: FontStyle.italic,
                  letterSpacing: 0.55,
                  fontSize: 15,
                ),
              ),
              Text(
                'Location: ${character.location.name}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                  fontStyle: FontStyle.italic,
                  letterSpacing: 0.55,
                  fontSize: 15,
                ),
              ),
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
    required this.stripeTint,
    required this.badge,
    required this.shadow,
  });

  final Color frameStart;
  final Color frameEnd;
  final Color frameBorder;
  final Color stripeTint;
  final Color badge;
  final Color shadow;

  factory _CardPalette.fromCharacter(CharacterModel character) {
    final status = character.status.toLowerCase();

    if (status == 'dead') {
      return const _CardPalette(
        frameStart: Color(0xFFFF6A6E),
        frameEnd: Color(0xFFFF3F43),
        frameBorder: Color(0xFFFF9699),
        stripeTint: Color(0x33FFFFFF),
        badge: Color(0xFFE93A40),
        shadow: Color(0xFF9F1A22),
      );
    }

    if (status == 'unknown') {
      return const _CardPalette(
        frameStart: Color(0xFF3A65D8),
        frameEnd: Color(0xFF2748B8),
        frameBorder: Color(0xFF7FA1FF),
        stripeTint: Color(0x29FFFFFF),
        badge: Color(0xFF2E4DBD),
        shadow: Color(0xFF1B2D77),
      );
    }

    if (character.id.isEven) {
      return const _CardPalette(
        frameStart: Color(0xFF5ECFA5),
        frameEnd: Color(0xFF39A77F),
        frameBorder: Color(0xFF9CF1D1),
        stripeTint: Color(0x2EFFFFFF),
        badge: Color(0xFF2FA37A),
        shadow: Color(0xFF1A6A4E),
      );
    }

    return const _CardPalette(
      frameStart: Color(0xFFFFA21D),
      frameEnd: Color(0xFFFF6A00),
      frameBorder: Color(0xFFFFC25E),
      stripeTint: Color(0x24FFFFFF),
      badge: Color(0xFFE96909),
      shadow: Color(0xFF9A3D06),
    );
  }
}
