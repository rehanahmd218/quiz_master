import 'package:flutter/material.dart';

class GradientScaffold extends StatelessWidget {
  const GradientScaffold({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Stack(
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: isDark
                  ? const [
                      Color(0xFF0B1028),
                      Color(0xFF1B1E4B),
                      Color(0xFF2A1464),
                    ]
                  : const [
                      Color(0xFFEFF4FF),
                      Color(0xFFDCE8FF),
                      Color(0xFFF9E0FF),
                    ],
            ),
          ),
          child: const SizedBox.expand(),
        ),
        Positioned(
          top: -100,
          right: -55,
          child: _GlowBlob(
            color: isDark ? const Color(0xFF00E5FF) : const Color(0xFF6C5CE7),
          ),
        ),
        Positioned(
          bottom: -140,
          left: -50,
          child: _GlowBlob(
            color: isDark ? const Color(0xFFFF3D9A) : const Color(0xFFFF7A59),
          ),
        ),
        Positioned(
          top: 210,
          left: -30,
          child: _GlowBlob(
            size: 180,
            color: isDark ? const Color(0xFF7C8BFF) : const Color(0xFF89A8FF),
          ),
        ),
        Positioned.fill(
          child: IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: isDark
                    ? Colors.black.withValues(alpha: 0.06)
                    : Colors.white.withValues(alpha: 0.06),
              ),
            ),
          ),
        ),
        SafeArea(child: child),
      ],
    );
  }
}

class _GlowBlob extends StatelessWidget {
  const _GlowBlob({required this.color, this.size = 220});

  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [
              color.withValues(alpha: 0.25),
              color.withValues(alpha: 0.03),
            ],
          ),
        ),
      ),
    );
  }
}
