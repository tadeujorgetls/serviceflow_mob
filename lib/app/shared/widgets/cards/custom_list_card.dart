import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_sizes.dart';

class CustomListCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Widget? trailing;
  final VoidCallback? onTap;

  const CustomListCard({super.key, required this.title, required this.subtitle, required this.icon, this.trailing, this.onTap});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Card(
      elevation: 0,
      color: AppColors.adaptiveSurface(context),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppSizes.radius)),
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(backgroundColor: AppColors.primary.withOpacity(isDark ? .24 : .1), child: Icon(icon, color: isDark ? Colors.white : AppColors.primary)),
        title: Text(title, style: TextStyle(fontWeight: FontWeight.w700, color: AppColors.adaptiveText(context))),
        subtitle: Text(subtitle, style: TextStyle(color: AppColors.adaptiveMuted(context))),
        trailing: trailing,
      ),
    );
  }
}
