import 'package:flutter/material.dart';
import '../../core/theme/URBONT_colors.dart';
import '../../core/theme/URBONT_spacing.dart';

class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;
  
  const AppCard({
    required this.child,
    this.padding,
    this.onTap,
    super.key,
  });
  
  @override
  Widget build(BuildContext context) {
    final card = Container(
      padding: padding ?? const EdgeInsets.all(URBONTSpacing.md),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(URBONTRadius.lg),
        border: Border.all(color: URBONTColors.border),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0D000000),
            offset: Offset(0, 1),
            blurRadius: 2,
          ),
        ],
      ),
      child: child,
    );
    
    if (onTap != null) {
      return InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(URBONTRadius.lg),
        child: card,
      );
    }
    
    return card;
  }
}
