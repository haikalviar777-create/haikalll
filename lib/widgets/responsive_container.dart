import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Membatasi lebar konten utama pada layar desktop/tablet agar menyerupai
/// tampilan aplikasi mobile yang rapi, elegan, dan bebas overflow.
class ResponsiveMobileFrame extends StatelessWidget {
  final Widget child;
  final double maxWidth;
  final bool showFrameDecoration;

  const ResponsiveMobileFrame({
    super.key,
    required this.child,
    this.maxWidth = 500,
    this.showFrameDecoration = true,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth > 620;
        if (!isWide) {
          return child;
        }
        return Container(
          color: const Color(0xFFEAF3ED),
          alignment: Alignment.topCenter,
          child: Container(
            width: maxWidth,
            margin: const EdgeInsets.symmetric(vertical: 12),
            decoration: showFrameDecoration
                ? BoxDecoration(
                    color: AppColors.background,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: AppColors.accentBorder),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF0E3320).withValues(alpha: 0.08),
                        blurRadius: 28,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  )
                : null,
            clipBehavior: showFrameDecoration ? Clip.antiAlias : Clip.none,
            child: child,
          ),
        );
      },
    );
  }
}
