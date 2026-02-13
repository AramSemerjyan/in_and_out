import 'package:flutter/material.dart';

import '../../../models/character_model.dart';

class CharacterCard extends StatelessWidget {
  const CharacterCard({
    super.key,
    required this.character,
    this.isFavorite = false,
    this.onFavoritePressed,
  });

  final CharacterModel character;
  final bool isFavorite;
  final VoidCallback? onFavoritePressed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final palette = _CardPalette.fromStatus(
      status: character.status,
      scheme: scheme,
      brightness: theme.brightness,
    );

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: LinearGradient(
              colors: <Color>[palette.frameStart, palette.frameEnd],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            border: Border.all(color: palette.frameBorder, width: 2.1),
            boxShadow: <BoxShadow>[
              BoxShadow(
                color: palette.glow.withValues(
                  alpha: theme.brightness == Brightness.dark ? 0.28 : 0.16,
                ),
                blurRadius: 26,
                spreadRadius: -8,
                offset: const Offset(0, 14),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(9),
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                color: Color.alphaBlend(
                  palette.panel.withValues(alpha: 0.86),
                  scheme.surface,
                ),
                border: Border.all(
                  color: palette.frameBorder.withValues(alpha: 0.75),
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  AspectRatio(
                    aspectRatio: 1.08,
                    child: _ArtSection(
                      character: character,
                      palette: palette,
                      isFavorite: isFavorite,
                      onFavoritePressed: onFavoritePressed,
                    ),
                  ),
                  _InfoSection(character: character, palette: palette),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ArtSection extends StatelessWidget {
  const _ArtSection({
    required this.character,
    required this.palette,
    required this.isFavorite,
    required this.onFavoritePressed,
  });

  final CharacterModel character;
  final _CardPalette palette;
  final bool isFavorite;
  final VoidCallback? onFavoritePressed;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(10, 10, 10, 8),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: Stack(
          fit: StackFit.expand,
          children: <Widget>[
            Image.network(
              character.image,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => Container(
                color: scheme.surfaceContainerHighest,
                alignment: Alignment.center,
                child: Icon(
                  Icons.person,
                  size: 44,
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: <Color>[
                    Colors.transparent,
                    palette.overlay.withValues(alpha: 0.18),
                    palette.overlay.withValues(alpha: 0.72),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
            Positioned(
              left: 8,
              top: 8,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: palette.badge.withValues(alpha: 0.10),
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(
                    color: palette.badge.withValues(alpha: 0.35),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Icon(
                      palette.statusIcon,
                      size: 14,
                      color: palette.badge.withValues(alpha: 0.72),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      palette.statusText,
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: palette.badge.withValues(alpha: 0.72),
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.2,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (onFavoritePressed != null)
              Positioned(
                right: 8,
                top: 8,
                child: Material(
                  color: Colors.black.withValues(alpha: 0.28),
                  shape: const CircleBorder(),
                  child: InkWell(
                    onTap: onFavoritePressed,
                    customBorder: const CircleBorder(),
                    child: Padding(
                      padding: const EdgeInsets.all(6),
                      child: Icon(
                        isFavorite ? Icons.star : Icons.star_border,
                        size: 16,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _InfoSection extends StatelessWidget {
  const _InfoSection({required this.character, required this.palette});

  final CharacterModel character;
  final _CardPalette palette;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 0, 12, 10),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              _SideOrb(
                label: 'Ep: ${character.episode.length}',
                color: palette.badge,
              ),
              const Spacer(),
              _TopBadge(label: 'id: ${character.id}', color: palette.badge),
              const SizedBox(width: 6),
              _SideOrb(
                label: _safeShort(character.gender),
                color: palette.badge,
              ),
            ],
          ),
          const SizedBox(height: 6),
          _NameRibbon(name: character.name, palette: palette),
          const SizedBox(height: 6),
          Text(
            _subtitleText(character),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodySmall?.copyWith(
              color: scheme.onSurfaceVariant,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.3,
            ),
          ),
          const SizedBox(height: 7),
          _LineInfo(
            icon: Icons.public,
            text: 'Origin: ${_safe(character.origin.name)}',
          ),
          const SizedBox(height: 4),
          _LineInfo(
            icon: Icons.location_on,
            text: 'Location: ${_safe(character.location.name)}',
          ),
          const SizedBox(height: 8),
          Text(
            _flavorText(character),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodySmall?.copyWith(
              color: scheme.onSurface.withValues(alpha: 0.85),
              fontStyle: FontStyle.italic,
              height: 1.15,
            ),
          ),
        ],
      ),
    );
  }

  static String _subtitleText(CharacterModel character) {
    final type = character.type.trim();
    if (type.isNotEmpty) {
      return '${_safe(character.species)} • $type';
    }
    return _safe(character.species);
  }

  static String _flavorText(CharacterModel character) {
    final status = character.status.toLowerCase();
    if (status == 'alive') {
      return '"Still standing across ${character.episode.length} adventures."';
    }
    if (status == 'dead') {
      return '"A fallen legend remembered in the multiverse."';
    }
    return '"Uncharted signals detected. Status unresolved."';
  }
}

class _NameRibbon extends StatelessWidget {
  const _NameRibbon({required this.name, required this.palette});

  final String name;
  final _CardPalette palette;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 36,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: LinearGradient(
          colors: <Color>[palette.ribbonStart, palette.ribbonEnd],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(color: palette.frameBorder.withValues(alpha: 0.55)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      alignment: Alignment.centerLeft,
      child: Text(
        name,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
          color: Colors.white,
          fontWeight: FontWeight.w800,
          letterSpacing: 0.4,
        ),
      ),
    );
  }
}

class _LineInfo extends StatelessWidget {
  const _LineInfo({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Row(
      children: <Widget>[
        Icon(icon, size: 13, color: scheme.onSurfaceVariant),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: scheme.onSurfaceVariant,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }
}

class _TopBadge extends StatelessWidget {
  const _TopBadge({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minWidth: 30, minHeight: 30),
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(999),
        color: color,
        border: Border.all(
          color: Colors.black.withValues(alpha: 0.55),
          width: 1.6,
        ),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: color.withValues(alpha: 0.45),
            blurRadius: 10,
            spreadRadius: 1,
          ),
        ],
      ),
      alignment: Alignment.center,
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
          color: Colors.black,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }
}

class _SideOrb extends StatelessWidget {
  const _SideOrb({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minWidth: 26, minHeight: 26),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(999),
        color: color.withValues(alpha: 0.94),
        border: Border.all(
          color: Colors.black.withValues(alpha: 0.55),
          width: 1.4,
        ),
      ),
      alignment: Alignment.center,
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          color: Colors.black,
          fontWeight: FontWeight.w900,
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
    required this.panel,
    required this.overlay,
    required this.ribbonStart,
    required this.ribbonEnd,
    required this.glow,
    required this.badge,
    required this.statusText,
    required this.statusIcon,
  });

  final Color frameStart;
  final Color frameEnd;
  final Color frameBorder;
  final Color panel;
  final Color overlay;
  final Color ribbonStart;
  final Color ribbonEnd;
  final Color glow;
  final Color badge;
  final String statusText;
  final IconData statusIcon;

  factory _CardPalette.fromStatus({
    required String status,
    required ColorScheme scheme,
    required Brightness brightness,
  }) {
    final surfaceBase = brightness == Brightness.dark
        ? scheme.surfaceContainerHigh
        : scheme.surface;

    switch (status.toLowerCase()) {
      case 'alive':
        return _CardPalette(
          frameStart: Color.alphaBlend(
            const Color(0xFF2F7D4E).withValues(alpha: 0.75),
            surfaceBase,
          ),
          frameEnd: Color.alphaBlend(
            const Color(0xFF65D184).withValues(alpha: 0.45),
            surfaceBase,
          ),
          frameBorder: const Color(0xFF9CF0B5),
          panel: const Color(0xFF102217),
          overlay: const Color(0xFF0D3D23),
          ribbonStart: const Color(0xFF286E44),
          ribbonEnd: const Color(0xFF4AA86A),
          glow: const Color(0xFF49C16F),
          badge: const Color(0xFFB8FF51),
          statusText: 'ALIVE',
          statusIcon: Icons.bolt,
        );
      case 'dead':
        return _CardPalette(
          frameStart: Color.alphaBlend(
            const Color(0xFF421316).withValues(alpha: 0.80),
            surfaceBase,
          ),
          frameEnd: Color.alphaBlend(
            const Color(0xFF8D2E3A).withValues(alpha: 0.55),
            surfaceBase,
          ),
          frameBorder: const Color(0xFFFF8B9B),
          panel: const Color(0xFF2A1014),
          overlay: const Color(0xFF47111A),
          ribbonStart: const Color(0xFF6B1E29),
          ribbonEnd: const Color(0xFF8F2C3A),
          glow: const Color(0xFFE35372),
          badge: const Color(0xFFFF5F7A),
          statusText: 'DEAD',
          statusIcon: Icons.close,
        );
      default:
        return _CardPalette(
          frameStart: Color.alphaBlend(
            const Color(0xFF22254D).withValues(alpha: 0.80),
            surfaceBase,
          ),
          frameEnd: Color.alphaBlend(
            const Color(0xFF4A4FA4).withValues(alpha: 0.45),
            surfaceBase,
          ),
          frameBorder: const Color(0xFFB0B4FF),
          panel: const Color(0xFF151B36),
          overlay: const Color(0xFF1D2255),
          ribbonStart: const Color(0xFF30367D),
          ribbonEnd: const Color(0xFF565ED0),
          glow: const Color(0xFF7E87FF),
          badge: const Color(0xFF9A8BFF),
          statusText: 'UNKNOWN',
          statusIcon: Icons.help_outline,
        );
    }
  }
}

String _safe(String value) {
  if (value.trim().isEmpty) {
    return 'Unknown';
  }
  return value;
}

String _safeShort(String value) {
  if (value.trim().isEmpty) {
    return '?';
  }
  return value.trim()[0].toUpperCase();
}
