import 'package:flutter/material.dart';

class AutoScrollText extends StatefulWidget {
  final String text;
  final TextStyle style;
  final double width;
  final Duration duration;

  const AutoScrollText({
    required this.text,
    required this.style,
    required this.width,
    this.duration = const Duration(seconds: 3),
    super.key,
  });

  @override
  State<AutoScrollText> createState() => _AutoScrollTextState();
}

class _AutoScrollTextState extends State<AutoScrollText>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _animation;
  double? _textWidth;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration);
    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _controller.reverse();
      } else if (status == AnimationStatus.dismissed) {
        _controller.forward();
      }
    });
    WidgetsBinding.instance.addPostFrameCallback((_) => _measureText());
  }

  void _measureText() {
    final textPainter = TextPainter(
      text: TextSpan(text: widget.text, style: widget.style),
      maxLines: 1,
      textDirection: TextDirection.ltr,
    )..layout();
    if (mounted) {
      setState(() {
        _textWidth = textPainter.width;
        final scrollDistance = widget.width - _textWidth!;
        if (_textWidth! > widget.width) {
          _animation = Tween<double>(
            begin: 0,
            end: scrollDistance,
          ).animate(CurvedAnimation(parent: _controller, curve: Curves.linear));
          _controller.forward();
        }
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_textWidth == null) {
      return SizedBox(
        width: widget.width,
        height: widget.style.fontSize! * 1.2,
      );
    }
    final needsScroll = _textWidth! > widget.width;
    return ClipRect(
      child: SizedBox(
        width: widget.width,
        height: widget.style.fontSize! * 1.2,
        child: needsScroll
            ? AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  return Align(
                    alignment: Alignment.centerLeft,
                    child: Transform.translate(
                      offset: Offset(_animation.value, 0),
                      child: SizedBox(width: _textWidth, child: child),
                    ),
                  );
                },
                child: Container(
                  color: Colors.red,
                  child: Text(
                    widget.text,
                    style: widget.style,
                    maxLines: 1,
                    overflow: TextOverflow.visible,
                  ),
                ),
              )
            : Text(
                widget.text,
                style: widget.style,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
      ),
    );
  }
}
