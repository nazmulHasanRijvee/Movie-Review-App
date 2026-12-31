import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class TextStyleExtension extends ThemeExtension<TextStyleExtension> {
  const TextStyleExtension();

  /// HEADLINES
  TextStyle get headLineLarge {
    return GoogleFonts.poppins(
      height: 1.25,
      fontSize: 30.sp,
      letterSpacing: 0,
      fontWeight: FontWeight.w700,
    );
  }

  TextStyle get headLineMedium {
    return GoogleFonts.poppins(
      height: 1.30,
      fontSize: 24.sp,
      letterSpacing: 0,
      fontWeight: FontWeight.w600,
    );
  }

  TextStyle get headLineSmall {
    return GoogleFonts.poppins(
      height: 1.30,
      fontSize: 22.sp,
      letterSpacing: 0,
      fontWeight: FontWeight.w700,
    );
  }

  /// TITLES
  TextStyle get titleLarge {
    return GoogleFonts.poppins(
      height: 1.30,
      fontSize: 20.sp,
      letterSpacing: 0,
      fontWeight: FontWeight.w700,
    );
  }

  TextStyle get titleMedium {
    return GoogleFonts.poppins(
      height: 1.30,
      fontSize: 18.sp,
      letterSpacing: 0.45,
      fontWeight: FontWeight.w700,
    );
  }

  TextStyle get titleSmall {
    return GoogleFonts.poppins(
      height: 1.35,
      fontSize: 16.sp,
      letterSpacing: 0,
      fontWeight: FontWeight.w600,
    );
  }

  /// BODY TEXT
  TextStyle get bodyLarge {
    return GoogleFonts.poppins(
      height: 1.45,
      fontSize: 14.sp,
      letterSpacing: 0,
      fontWeight: FontWeight.w400,
    );
  }

  TextStyle get bodyMedium {
    return GoogleFonts.poppins(
      height: 1.42,
      fontSize: 12.sp,
      letterSpacing: 0,
      fontWeight: FontWeight.w400,
    );
  }

  TextStyle get bodySmall {
    return GoogleFonts.poppins(
      height: 1.35,
      fontSize: 10.sp,
      letterSpacing: 0,
      fontWeight: FontWeight.w400,
    );
  }

  /// LABELS
  TextStyle get labelLarge {
    return GoogleFonts.poppins(
      height: 1.20,
      fontSize: 14.sp,
      letterSpacing: 0,
      fontWeight: FontWeight.w600,
    );
  }

  TextStyle get labelMedium {
    return GoogleFonts.poppins(
      height: 1.20,
      fontSize: 12.sp,
      letterSpacing: 0,
      fontWeight: FontWeight.w600,
    );
  }

  TextStyle get labelSmall {
    return GoogleFonts.poppins(
      height: 1.20,
      fontSize: 10.sp,
      letterSpacing: 0,
      fontWeight: FontWeight.w500,
    );
  }

  /// BRAND & BUTTONS
  TextStyle get brand {
    return GoogleFonts.khand(
      height: 1.15,
      fontSize: 24.sp,
      letterSpacing: 0,
      fontWeight: FontWeight.w600,
    );
  }

  TextStyle get button {
    return GoogleFonts.poppins(
      height: 1.20,
      fontSize: 16.sp,
      letterSpacing: 0.4,
      fontWeight: FontWeight.w800,
    );
  }

  @override
  ThemeExtension<TextStyleExtension> copyWith() => this;

  @override
  ThemeExtension<TextStyleExtension> lerp(
    covariant ThemeExtension<TextStyleExtension>? other,
    double t,
  ) {
    if (other is! TextStyleExtension) {
      return this;
    }
    return t < 0.5 ? this : other;
  }
}
