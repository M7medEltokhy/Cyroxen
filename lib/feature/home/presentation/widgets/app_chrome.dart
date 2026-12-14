import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../src/core/theme/app_colors.dart';

/// CYROXEN top bar: logo, brand, user identity, avatar and theme toggle.
class AppTopBar extends StatelessWidget {
  const AppTopBar({
    super.key,
    required this.displayName,
    required this.roleLabel,
    required this.onToggleTheme,
    this.onSignOut,
  });

  final String displayName;
  final String roleLabel;
  final VoidCallback onToggleTheme;
  final VoidCallback? onSignOut;

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(16.w, 10.h, 16.w, 12.h),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12.r),
                child: Image.asset(
                  'assets/images/logo.png',
                  width: 44.r,
                  height: 44.r,
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(width: 12.w),
              Text(
                'CYROXEN',
                style: TextStyle(
                  fontSize: 21.sp,
                  fontWeight: FontWeight.w800,
                  color: c.textPrimary,
                  letterSpacing: 0.5,
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      displayName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w700,
                        color: c.textPrimary,
                      ),
                    ),
                    Text(
                      roleLabel,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 13.sp, color: c.textSecondary),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 14.w),
              if (onSignOut != null)
                PopupMenuButton<String>(
                  tooltip: 'Account',
                  padding: EdgeInsets.zero,
                  color: c.surfaceElevated,
                  onSelected: (value) {
                    if (value == 'sign_out') onSignOut!();
                  },
                  itemBuilder: (context) => [
                    PopupMenuItem(
                      value: 'sign_out',
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.logout_rounded,
                            size: 18.r,
                            color: c.critical,
                          ),
                          SizedBox(width: 10.w),
                          Text(
                            'Sign out',
                            style: TextStyle(
                              fontSize: 15.sp,
                              fontWeight: FontWeight.w600,
                              color: c.textPrimary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                  child: Icon(
                    Icons.account_circle_outlined,
                    size: 30.r,
                    color: c.textSecondary,
                  ),
                )
              else
                Icon(
                  Icons.account_circle_outlined,
                  size: 30.r,
                  color: c.textSecondary,
                ),
              SizedBox(width: 14.w),
              GestureDetector(
                onTap: onToggleTheme,
                child: Icon(
                  dark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
                  size: 24.r,
                  color: c.textPrimary,
                ),
              ),
            ],
          ),
        ),
        Divider(color: c.border, height: 1, thickness: 1),
      ],
    );
  }
}

/// Bottom navigation: inset surface bar, selected tab gets an elevated
/// background plus a 3px accent top line.
class AppBottomNav extends StatelessWidget {
  const AppBottomNav({
    super.key,
    required this.items,
    required this.selectedIndex,
    required this.onTap,
  });

  final List<BottomNavItem> items;
  final int selectedIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    final dark = Theme.of(context).brightness == Brightness.dark;
    final selectedColor = dark ? c.accent : c.primary;

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 6.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: c.surface,
        // borderRadius: BorderRadius.all(Radius.circular(14.r)),
      ),
      height: 62.h,
      child: Row(
        children: [
          for (var i = 0; i < items.length; i++)
            Expanded(
              child: InkWell(
                onTap: () => onTap(i),
                child: Container(
                  color: i == selectedIndex
                      ? c.surfaceElevated
                      : Colors.transparent,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        height: 3.h,
                        color: i == selectedIndex
                            ? selectedColor
                            : Colors.transparent,
                      ),
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              items[i].icon,
                              size: 24.r,
                              color: i == selectedIndex
                                  ? selectedColor
                                  : c.textSecondary,
                            ),
                            SizedBox(height: 4.h),
                            Text(
                              items[i].label,
                              style: TextStyle(
                                fontSize: 13.sp,
                                fontWeight: i == selectedIndex
                                    ? FontWeight.w700
                                    : FontWeight.w500,
                                color: i == selectedIndex
                                    ? selectedColor
                                    : c.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class BottomNavItem {
  const BottomNavItem({required this.icon, required this.label});
  final IconData icon;
  final String label;
}
