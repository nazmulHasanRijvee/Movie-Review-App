part of '../theme_data.dart';

/// Filled Button
///
/// Light Theme
class _FilledButtonLightThemeData with ThemeExtensions {
  FilledButtonThemeData call() {
    return FilledButtonThemeData(
      style: ButtonStyle(
        shape: WidgetStatePropertyAll<RoundedRectangleBorder>(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(dimensions.radius.md.r),
          ),
        ),
        padding: WidgetStateProperty.all(
          EdgeInsets.symmetric(horizontal: dimensions.spacing.xl.w),
        ),
        minimumSize: WidgetStateProperty.all(
          Size(dimensions.sizes.xl.w, dimensions.sizes.md2.h),
        ),
        textStyle: WidgetStateProperty.all(textStyle.titleSmall),
      ),
    );
  }
}

/// Dark Theme
class _FilledButtonDarkThemeData with ThemeExtensions {
  FilledButtonThemeData call() {
    return FilledButtonThemeData(
      style: ButtonStyle(
        shape: WidgetStateProperty.all(
          StadiumBorder(
            side: BorderSide(
              color: darkColor.primary,
              width: dimensions.spacing.xxs,
            ),
          ),
        ),
        padding: WidgetStateProperty.all(
          EdgeInsets.symmetric(horizontal: dimensions.spacing.xl.w),
        ),
        minimumSize: WidgetStateProperty.all(
          Size(dimensions.sizes.xl.w, dimensions.sizes.md2.h),
        ),
        textStyle: WidgetStateProperty.all(textStyle.titleSmall),
      ),
    );
  }
}

/// Elevated Button
///
/// Light Theme
class _ElevatedButtonLightThemeData with ThemeExtensions {
  ElevatedButtonThemeData call() {
    return ElevatedButtonThemeData(
      style: ButtonStyle(
        elevation: WidgetStateProperty.all(5),
        backgroundColor: WidgetStateProperty.all(lightColor.accent.yellow),
        shape: WidgetStateProperty.all(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(dimensions.radius.md.r),
          ),
        ),
        minimumSize: WidgetStateProperty.all(
          Size(dimensions.sizes.xl.w, dimensions.sizes.md2.h),
        ),
        textStyle: WidgetStateProperty.all(textStyle.button),
      ),
    );
  }
}

/// Dark Theme
class _ElevatedButtonDarkThemeData with ThemeExtensions {
  ElevatedButtonThemeData call() {
    return ElevatedButtonThemeData(
      style: ButtonStyle(
        elevation: WidgetStateProperty.all(5),
        backgroundColor: WidgetStateProperty.all(darkColor.accent.yellow),
        shape: WidgetStateProperty.all(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(dimensions.radius.md.r),
          ),
        ),
        minimumSize: WidgetStateProperty.all(
          Size(dimensions.sizes.xl.w, dimensions.sizes.md2.h),
        ),
        textStyle: WidgetStateProperty.all(textStyle.button),
      ),
    );
  }
}

/// Outlined Button
///
/// Light Theme
class _OutlinedButtonLightThemeData with ThemeExtensions {
  OutlinedButtonThemeData call() {
    final accentColor = lightColor.accent;

    return OutlinedButtonThemeData(
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.all(accentColor.yellow),
        side: WidgetStateProperty.all(
          BorderSide(
            color: accentColor.yellow,
            width: dimensions.spacing.xxs,
          ),
        ),
        shape: WidgetStateProperty.all(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(dimensions.radius.md.r),
          ),
        ),
        minimumSize: WidgetStateProperty.all(
          Size(dimensions.sizes.xl.w, dimensions.sizes.md2.h),
        ),
        textStyle: WidgetStateProperty.all(textStyle.button),
      ),
    );
  }
}

/// Dark Theme
class _OutlinedButtonDarkThemeData with ThemeExtensions {
  OutlinedButtonThemeData call() {
    final accentColor = darkColor.accent;

    return OutlinedButtonThemeData(
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.all(accentColor.yellow),
        side: WidgetStateProperty.all(
          BorderSide(
            color: accentColor.yellow,
            width: dimensions.spacing.xxs,
          ),
        ),
        shape: WidgetStateProperty.all(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(dimensions.radius.md.r),
          ),
        ),
        minimumSize: WidgetStateProperty.all(
          Size(dimensions.sizes.xl.w, dimensions.sizes.md2.h),
        ),
        textStyle: WidgetStateProperty.all(textStyle.button),
      ),
    );
  }
}

/// Text Button
///
/// Light Theme
class _TextButtonLightThemeData with ThemeExtensions {
  TextButtonThemeData call() {
    return TextButtonThemeData(
      style: ButtonStyle(
        foregroundColor: WidgetStatePropertyAll(lightColor.text.secondary),
        textStyle: WidgetStateProperty.all(
          textStyle.labelLarge.copyWith(fontWeight: FontWeight.w500),
        ),
      ),
    );
  }
}

/// Dark Theme
class _TextButtonDarkThemeData with ThemeExtensions {
  TextButtonThemeData call() {
    return TextButtonThemeData(
      style: ButtonStyle(
        foregroundColor: WidgetStatePropertyAll(darkColor.text.secondary),
        textStyle: WidgetStateProperty.all(
          textStyle.labelLarge.copyWith(fontWeight: FontWeight.w500),
        ),
      ),
    );
  }
}
