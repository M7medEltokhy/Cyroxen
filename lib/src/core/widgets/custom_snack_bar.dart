import 'package:cyroxen/src/core/widgets/custom_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

SnackBar customSnackBar(String errorMsg, {Color? color}) {
  return SnackBar(
    behavior: SnackBarBehavior.floating,
    margin: EdgeInsets.symmetric(horizontal: 10.w, vertical: 30.h),
    padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 15.h),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.r)),
    backgroundColor: color ?? Colors.red.shade900,
    content: Row(
      children: [
        Icon(CupertinoIcons.info, color: Colors.white, size: 25.r),
        Gap(10.w),
        Expanded(
          child: CustomText(
            text: errorMsg,
            color: Colors.white,
            size: 14.sp,
            weight: FontWeight.w500,
          ),
        ),
      ],
    ),
  );
}
