import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';

class AppTextStyles {
  AppTextStyles._();

  static TextStyle h1(BuildContext context) => Theme.of(context).textTheme.displayLarge!.copyWith(fontSize: 32.sp);

  static TextStyle h2(BuildContext context) => Theme.of(context).textTheme.displayMedium!.copyWith(fontSize: 28.sp);

  static TextStyle h3(BuildContext context) => Theme.of(context).textTheme.displaySmall!.copyWith(fontSize: 24.sp);

  static TextStyle titleLarge(BuildContext context) => Theme.of(context).textTheme.titleLarge!.copyWith(fontSize: 20.sp, fontWeight: FontWeight.w600);

  static TextStyle titleMedium(BuildContext context) => Theme.of(context).textTheme.titleMedium!.copyWith(fontSize: 18.sp, fontWeight: FontWeight.w600);

  static TextStyle titleSmall(BuildContext context) => Theme.of(context).textTheme.titleSmall!.copyWith(fontSize: 16.sp, fontWeight: FontWeight.w600);

  static TextStyle body(BuildContext context) => Theme.of(context).textTheme.bodyMedium!.copyWith(fontSize: 14.sp);

  static TextStyle bodyBold(BuildContext context) => Theme.of(context).textTheme.bodyMedium!.copyWith(fontSize: 14.sp, fontWeight: FontWeight.w600);

  static TextStyle caption(BuildContext context) => Theme.of(context).textTheme.bodySmall!.copyWith(fontSize: 12.sp, color: Theme.of(context).colorScheme.onSurfaceVariant);

  static TextStyle textStyle(BuildContext context, double fontSize, {FontWeight fontWeight = FontWeight.w400, Color? color, lineThrough = false, double height = 1.2}) {
    final appColors = Theme.of(context).extension<AppColors>()!;
    return GoogleFonts.sora(
      height: height,
      color: color ?? appColors.brand,
      fontWeight: fontWeight,
      fontSize: fontSize,
      letterSpacing: -0.3,
      decoration: lineThrough ? TextDecoration.lineThrough : TextDecoration.none,
      decorationColor: color ?? appColors.brand,
    );
  }

  // static TextStyle textStyle1(BuildContext context, double fontSize, {FontWeight fontWeight = FontWeight.w400, Color? color, lineThrough = false, double height = 1.2}) {
  //   final appColors = Theme.of(context).extension<AppColors>()!;
  //   return GoogleFonts.inter(
  //     height: height,
  //     color: color ?? appColors.brand,
  //     fontWeight: fontWeight,
  //     fontSize: fontSize,
  //     decoration: lineThrough ? TextDecoration.lineThrough : TextDecoration.none,
  //     decorationColor: color ?? appColors.brand,
  //   );
  // }




}
