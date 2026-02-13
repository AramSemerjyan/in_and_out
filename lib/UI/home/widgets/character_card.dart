import 'package:flutter/material.dart';

import '../../../models/character_model.dart';

class CharacterCard extends StatelessWidget {
  final CharacterModel character;

  const CharacterCard({super.key, required this.character});

  @override
  Widget build(BuildContext context) {
    final palette = _CardPalette.fromCharacter(character);

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 320),
        child: AspectRatio(
          aspectRatio: 0.69,
          child: DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              gradient: LinearGradient(
                colors: <Color>[palette.frameStart, palette.frameEnd],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              border: Border.all(color: palette.frameBorder, width: 2),
              boxShadow: <BoxShadow>[
                BoxShadow(
                  color: palette.shadow.withValues(alpha: 0.34),
                  blurRadius: 24,
                  spreadRadius: -7,
                  offset: const Offset(0, 14),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Stack(
                children: <Widget>[
                  Positioned.fill(
                    child: CustomPaint(
                      painter: _StripePainter(color: palette.stripeTint),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          _teamLabel(character),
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
                        const SizedBox(height: 7),
                        Expanded(
                          child: _CharacterArtWindow(
                            character: character,
                            iconColor: palette.frameStart,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: <Widget>[
                            _StarRow(filledStars: _starCount(character)),
                            const Spacer(),
                            Container(
                              width: 7,
                              height: 7,
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.86),
                                shape: BoxShape.circle,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 5),
                        Text(
                          _playerLabel(character),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                            fontStyle: FontStyle.italic,
                            letterSpacing: 0.48,
                            fontSize: 22,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    right: 12,
                    bottom: 34,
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
                        _badgeId(character).toString(),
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
            ),
          ),
        ),
      ),
    );
  }
}

class _CharacterArtWindow extends StatelessWidget {
  const _CharacterArtWindow({required this.character, required this.iconColor});

  final CharacterModel character;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: const _CardWindowClipper(),
      child: Stack(
        fit: StackFit.expand,
        children: <Widget>[
          const ColoredBox(color: Colors.white),
          Image.network(
            character.image,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => ColoredBox(
              color: Colors.white,
              child: Icon(Icons.person, size: 52, color: iconColor),
            ),
          ),
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: <Color>[
                  Colors.white.withValues(alpha: 0.18),
                  Colors.transparent,
                  Colors.white.withValues(alpha: 0.20),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StarRow extends StatelessWidget {
  const _StarRow({required this.filledStars});

  final int filledStars;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List<Widget>.generate(5, (int index) {
        return Padding(
          padding: const EdgeInsets.only(right: 2),
          child: Icon(
            index < filledStars ? Icons.star : Icons.star_border,
            color: Colors.white.withValues(alpha: 0.95),
            size: 13,
          ),
        );
      }),
    );
  }
}

class _CardWindowClipper extends CustomClipper<Path> {
  const _CardWindowClipper();

  @override
  Path getClip(Size size) {
    final width = size.width;
    final height = size.height;
    const topCut = 16.0;
    const notchDepth = 16.0;

    return Path()
      ..moveTo(0, 0)
      ..lineTo(width - (topCut * 2.0), 0)
      ..lineTo(width - topCut, topCut)
      ..lineTo(width, topCut)
      ..lineTo(width, height)
      ..lineTo(width * 0.62, height)
      ..lineTo(width * 0.52, height - notchDepth)
      ..lineTo(width * 0.41, height - notchDepth)
      ..lineTo(width * 0.31, height)
      ..lineTo(0, height)
      ..close();
  }

  @override
  bool shouldReclip(covariant _CardWindowClipper oldClipper) => false;
}

class _StripePainter extends CustomPainter {
  const _StripePainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 5.5
      ..style = PaintingStyle.stroke;

    const spacing = 15.0;
    for (double x = -size.height; x < size.width; x += spacing) {
      canvas.drawLine(
        Offset(x, 0),
        Offset(x + size.height, size.height),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _StripePainter oldDelegate) =>
      oldDelegate.color != color;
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

String _playerLabel(CharacterModel character) {
  final label = character.name.trim();
  if (label.isEmpty) {
    return 'UNKNOWN';
  }
  return label.toUpperCase();
}

int _starCount(CharacterModel character) {
  final episodes = character.episode.length;
  final stars = (episodes / 10).ceil();
  return stars.clamp(1, 5);
}

int _badgeId(CharacterModel character) {
  if (character.id <= 99) {
    return character.id;
  }
  final compact = character.id % 100;
  if (compact == 0) {
    return 100;
  }
  return compact;
}
