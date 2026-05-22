import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

class CustomGradientAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final List<Widget>? actions;

  const CustomGradientAppBar({super.key, required this.title, this.actions});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final foreground = isDark ? Colors.white : AppColors.primaryDark;
    final gradient = isDark
        ? const LinearGradient(colors: [Color(0xFF0F172A), Color(0xFF1E3A8A)])
        : const LinearGradient(colors: [Colors.white, Color(0xFFEAF2FF)]);

    return AppBar(
      title: Text(
        title,
        style: TextStyle(color: foreground, fontWeight: FontWeight.w800),
      ),
      centerTitle: false,
      elevation: 0,
      scrolledUnderElevation: 0,
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      foregroundColor: foreground,
      iconTheme: IconThemeData(color: foreground),
      actionsIconTheme: IconThemeData(color: foreground),
      actions: actions,
      flexibleSpace: DecoratedBox(decoration: BoxDecoration(gradient: gradient)),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
