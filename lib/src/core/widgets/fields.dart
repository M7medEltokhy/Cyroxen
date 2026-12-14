import 'package:cyroxen/src/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


/// Underlined text field matching the auth screens.
class AuthField extends StatelessWidget {
  const AuthField({
    super.key,
    required this.label,
    required this.controller,
    required this.hintText,
    this.icon,
    this.obscureText = false,
    this.keyboardType,
    this.onSubmitted,
    this.trailing,
  });

  final String label;
  final String hintText;
  final IconData? icon;
  final TextEditingController controller;
  final bool obscureText;
  final TextInputType? keyboardType;
  final ValueChanged<String>? onSubmitted;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w700,
            color: c.textPrimary,
          ),
        ),
        SizedBox(height: 6.h),
        Row(
          children: [
            if (icon != null) ...[
              Icon(icon, size: 20.r, color: c.textSecondary),
              SizedBox(width: 10.w),
            ],
            Expanded(
              child: TextField(
                controller: controller,
                obscureText: obscureText,
                keyboardType: keyboardType,
                style: TextStyle(fontSize: 16.sp, color: c.textPrimary),
                cursorColor: c.accent,
                decoration: InputDecoration(
                  isDense: true,
                  border: InputBorder.none,
                  hintText: hintText,
                  hintStyle: TextStyle(
                    fontSize: 16.sp,
                    color: c.textSecondary,
                  ),
                  contentPadding: EdgeInsets.only(bottom: 8.h),
                ),
                onSubmitted: onSubmitted,
              ),
            ),
            ?trailing,
          ],
        ),
        Divider(height: 1, thickness: 1, color: c.textSecondary.withValues(alpha: 0.55)),
      ],
    );
  }
}

/// Thin numeric cell for the 6-digit verification/reset codes.
class OtpBox extends StatelessWidget {
  const OtpBox({super.key, required this.controller, required this.focusNode});

  final TextEditingController controller;
  final FocusNode focusNode;

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    return SizedBox(
      width: 44.w,
      child: TextField(
        controller: controller,
        focusNode: focusNode,
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        style: TextStyle(
          fontSize: 22.sp,
          fontWeight: FontWeight.w600,
          color: c.textPrimary,
        ),
        cursorColor: c.accent,
        inputFormatters: [
          FilteringTextInputFormatter.digitsOnly,
          LengthLimitingTextInputFormatter(1),
        ],
        decoration: InputDecoration(
          isDense: true,
          border: InputBorder.none,
          contentPadding: EdgeInsets.only(bottom: 8.h),
        ),
      ),
    );
  }

  /// Convenience: builds the 6-box row.
  static Widget row({
    required List<TextEditingController> controllers,
    required List<FocusNode> nodes,
    void Function(String value, int index)? onChanged,
  }) {
    return Builder(
      builder: (context) {
        final c = AppColors.of(context);
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(controllers.length, (i) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                OtpBox(controller: controllers[i], focusNode: nodes[i]),
                Container(
                  width: 44.w,
                  height: 1,
                  color: c.textSecondary.withValues(alpha: 0.55),
                ),
              ],
            );
          }),
        );
      },
    );
  }
}

/// Underlined search field with a magnifier icon on the right.
class SearchField extends StatelessWidget {
  const SearchField({
    super.key,
    required this.controller,
    required this.hintText,
    this.onChanged,
  });

  final TextEditingController controller;
  final String hintText;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    return TextField(
      controller: controller,
      onChanged: onChanged,
      style: TextStyle(fontSize: 15.sp, color: c.textPrimary),
      cursorColor: c.accent,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: TextStyle(fontSize: 15.sp, color: c.textSecondary),
        suffixIcon: Icon(Icons.search, color: c.textSecondary, size: 22.r),
        enabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: c.border),
        ),
        focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: c.accent),
        ),
      ),
    );
  }
}
