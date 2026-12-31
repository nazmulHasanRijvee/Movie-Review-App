import 'package:flutter/material.dart';

class Dimensions extends ThemeExtension<Dimensions> {
  const Dimensions();

  /// Desing-Tokens for spacing, radius, sizes etc.
  final spacing = const AppSpacing();
  final radius = const AppRadius();
  final sizes = const AppSizes();

  @override
  ThemeExtension<Dimensions> lerp(
    covariant ThemeExtension<Dimensions>? other,
    double t,
  ) {
    if (other is! Dimensions) {
      return this;
    }
    // Constants don't really lerp, but we return 'this' (or other if t >= 0.5)
    // as per previous behavior. If we wanted to lerp, we'd need to lerp the
    // fields, but these are just buckets of constants.
    return t < 0.5 ? this : other;
  }

  @override
  ThemeExtension<Dimensions> copyWith() {
    return const Dimensions();
  }
}

/// Spacing & stroke design tokens used for gaps, padding, margins, borders.
///
/// Values are raw logical pixels tuned to the Cinephiler Figma (360×800):
/// apply `.verticalSpace` / `.horizontalSpace` / `.w` / `.h` at UI call sites.
/// Keep border widths (`xxxs`, `xxs`) unscaled.
class AppSpacing {
  const AppSpacing();

  /// 1 px — Figma standard border/divider stroke (inputs, cards, logger boxes)
  final double xxxs = 1;

  /// 2 px — Figma button outline stroke & tight star/logger spacing
  final double xxs = 2;

  /// 4 px — Figma bottom-nav icon-to-label gap
  final double xs = 4;

  /// 6 px — Figma compact card metadata gap
  final double sm2 = 6;

  /// 8 px — Figma movie-card internal spacing & navbar vertical padding
  final double sm = 8;

  /// 12 px — Standard mid gap (between Figma 10 logger gap & 13–16 margins)
  final double md = 12;

  /// 16 px — Figma screen horizontal margin (Login/Home/Header: 13–18 px)
  final double lg = 16;

  /// 20 px — Figma bottom navbar horizontal item spacing
  final double lg2 = 20;

  /// 24 px — Section / generous component spacing
  final double xl = 24;

  /// 32 px — Large section break
  final double xxl = 32;

  /// 40 px — Extra large vertical separation
  final double xxl2 = 40;

  /// 48 px — Major layout spacing
  final double xxxl = 48;

  /// 64 px — Offset spacing
  final double offset = 64;
}

/// Border Radius design tokens tuned to the Cinephiler Figma (360×800).
///
/// Apply `.r` at call sites so corners scale proportionally without stretching.
class AppRadius {
  const AppRadius();

  /// 2 px — Micro rounding
  final double xxs = 2;

  /// 4 px — Checkbox & tiny tags (Figma Review screen small box: 4 px)
  final double xs = 4;

  /// 8 px — Movie poster cards (Figma: 52 uses)
  final double sm = 8;

  /// 14 px — Buttons, text inputs, logger boxes (Figma: 55 uses)
  final double md = 14;

  /// 20 px — Large cards / review sheet (Figma Review card: 20 px)
  final double lg = 20;

  /// 40 px — Auth cards & rounded icon badges (Figma Login/Forgot PW: 40 px)
  final double xl = 40;

  /// Fully rounded / pill shape (avatars, stadium buttons)
  final double pill = 999;
}

/// Component size design tokens tuned to the Cinephiler Figma (360×800).
///
/// Examples: icons, buttons, inputs, avatars, logos, bottom navbar.
class AppSizes {
  const AppSizes();

  /// 16 px — Small inline icons & badges
  final double xs = 16;

  /// 24 px — Standard Iconly icons (bottom nav, search, header)
  final double sm = 24;

  /// 32 px — Medium icons / compact controls (Figma Publish button: 36 px)
  final double md = 32;

  /// 40 px — Default input & primary button height (Figma: all inputs & CTAs)
  final double md2 = 40;

  /// 48 px — Minimum accessible touch target / small avatar
  final double lg = 48;

  /// 56 px — Tall button / FAB / compact bar
  final double lg2 = 56;

  /// 64 px — User avatar / navbar reference (Figma: Avatar 60, Navbar 70)
  final double xl = 64;

  /// 80 px — Large thumbnail / header area
  final double xxl = 80;

  /// 100 px — Splash logo container
  final double xxxl = 100;
}
