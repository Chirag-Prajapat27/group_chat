import 'package:flutter/material.dart';

class AppColors extends ThemeExtension<AppColors> {
	const AppColors({
		required this.brand,
		required this.success,
		required this.warning,
		required this.errorAlt,
		required this.info,
		required this.white,
		required this.darkBlue,
		required this.blue,
		required this.lightBlue,
		required this.lightGrey,
		required this.inputGrey,
		required this.black,
		required this.subtext,
		required this.darkSubtext,
		required this.brownLight,
		required this.blueBg,
		required this.gray1,
	});

	final Color brand;
	final Color success;
	final Color warning;
	final Color errorAlt;
	final Color info;
	final Color white;
	final Color darkBlue;
	final Color lightBlue;
	final Color lightGrey;
	final Color inputGrey;
	final Color black;
	final Color blue;
	final Color subtext;
	final Color darkSubtext;
	final Color brownLight;
	final Color blueBg;
	final Color gray1;

	static AppColors light() => const AppColors(
			brand: Color(0xFF135CF7),
			success: Color(0xFF0FB127),
			warning: Color(0xFFF79009),
			errorAlt: Color(0xFFD92D20),
			info: Color(0xFF2E90FA),
			white : Color(0xFFFFFFFF),
			darkBlue: Color(0xFF001646),
			blue: Color(0xFF135CF7),
			lightBlue: Color(0xFFE2EBFF),
			lightGrey: Color(0xFFD0D5DD),
			inputGrey: Color(0xFF101928),
			black: Color(0xFF000000),
			subtext: Color(0x80000000),
			// subtext: Color(0xFF272727),
			darkSubtext: Color(0x80000000),
			brownLight: Color(0xAAF7A000),
			blueBg : Color(0xffE9F0FF),
      gray1 : Color(0xff667185)

	);

	static AppColors dark() => const AppColors(
			brand: Color(0xFF4C8DFF),
			success: Color(0xFF32D583),
			warning: Color(0xFFFDB022),
			errorAlt: Color(0xFFF97066),
			info: Color(0xFF53B1FD),
			white : Color(0xFF000000),
			darkBlue: Color(0xFFEAEFF7),
			blue: Color(0xFF135CF7),
			lightBlue: Color(0xFF33446B),
			lightGrey: Color(0xFFD0D5DD),
			inputGrey: Color(0xFF101928),
			black: Color(0xFFEAEFF7),
			subtext: Color(0x80EAEFF7),
			// subtext: Color(0xFFD0D5DD),
			darkSubtext: Color(0xFF000000),
			brownLight: Color(0x1AFDB022),
			blueBg : Color(0xffE9F0FF),
      gray1 : Color(0xff667185)

	);

	@override
	AppColors copyWith({
		Color? brand,
		Color? success,
		Color? warning,
		Color? errorAlt,
		Color? info,
		Color? white,
		Color? darkBlue,
		Color? blue,
		Color? lightBlue,
		Color? lightGrey,
		Color? inputGrey,
		Color? black,
		Color? subtext,
		Color? darkSubtext,
		Color? brownLight,
		Color? blueBg,
		Color? gray1,

	}) {
		return AppColors(
			brand: brand ?? this.brand,
			success: success ?? this.success,
			warning: warning ?? this.warning,
			errorAlt: errorAlt ?? this.errorAlt,
			info: info ?? this.info,
			white: white ?? this.white,
			darkBlue: darkBlue ?? this.darkBlue,
			blue: blue ?? this.blue,
			lightBlue: lightBlue ?? this.lightBlue,
			lightGrey: lightGrey ?? this.lightGrey,
			inputGrey: inputGrey ?? this.inputGrey,
			black: black ?? this.black,
			subtext: subtext ?? this.subtext,
			darkSubtext: darkSubtext ?? this.subtext,
			brownLight: brownLight ?? this.brownLight,
			blueBg: blueBg ?? this.brownLight,
      gray1: gray1 ?? this.gray1,
		);
	}

	@override
	AppColors lerp(ThemeExtension<AppColors>? other, double t) {
		if (other is! AppColors) return this;
		return AppColors(
			brand: Color.lerp(brand, other.brand, t)!,
			success: Color.lerp(success, other.success, t)!,
			warning: Color.lerp(warning, other.warning, t)!,
			errorAlt: Color.lerp(errorAlt, other.errorAlt, t)!,
			info: Color.lerp(info, other.info, t)!,
			blue: Color.lerp(blue, other.blue, t)!,
			white: Color.lerp(white, other.white, t)!,
			darkBlue: Color.lerp(darkBlue, other.darkBlue, t)!,
			lightBlue: Color.lerp(lightBlue, other.lightBlue, t)!,
			lightGrey: Color.lerp(lightGrey, other.lightGrey, t)!,
			inputGrey: Color.lerp(inputGrey, other.inputGrey, t)!,
			black: Color.lerp(black, other.black, t)!,
			subtext: Color.lerp(subtext, other.subtext, t)!,
			darkSubtext: Color.lerp(darkSubtext, other.darkSubtext, t)!,
			brownLight: Color.lerp(brownLight, other.brownLight, t)!,
			blueBg: Color.lerp(blueBg, other.blueBg, t)!,
      gray1: Color.lerp(gray1, other.gray1, t)!,
		);
	}
}
