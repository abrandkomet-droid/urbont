import 'package:flutter/material.dart';
import 'urbont_colors.dart';
import 'urbont_typography.dart';

class URBONTAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool showBackButton;
  final bool showLogo;
  final List<Widget>? actions;

  const URBONTAppBar({
    required this.title,
    this.showBackButton = true,
    this.showLogo = false,
    this.actions,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: URBONTColors.primary,
      foregroundColor: Colors.white,
      elevation: 0,
      leading: showBackButton
          ? IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => Navigator.of(context).pop(),
            )
          : null,
      title: showLogo
          ? Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                // TODO: Add URBONT logo
                Text(title, style: URBONTTypography.h3.copyWith(color: Colors.white)),
              ],
            )
          : Text(title, style: URBONTTypography.h3.copyWith(color: Colors.white)),
      actions: actions,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
