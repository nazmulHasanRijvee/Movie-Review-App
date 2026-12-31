part of '../theme_data.dart';

class _BottomNavigationBarLightThemeData with ThemeExtensions {
  BottomNavigationBarThemeData call() {
    return BottomNavigationBarThemeData(
      elevation: .5,
      showSelectedLabels: true,
      showUnselectedLabels: true,
      type: BottomNavigationBarType.fixed,
      selectedItemColor: lightColor.bottomNavBar.selectedItem,
      unselectedItemColor: lightColor.bottomNavBar.unselectedItem,
      selectedIconTheme: IconThemeData(size: dimensions.sizes.sm.r),
      unselectedIconTheme: IconThemeData(size: dimensions.sizes.sm.r),
      selectedLabelStyle: textStyle.labelSmall,
      unselectedLabelStyle: textStyle.bodySmall,
    );
  }
}

class _BottomNavigationBarDarkThemeData with ThemeExtensions {
  BottomNavigationBarThemeData call() {
    return BottomNavigationBarThemeData(
      elevation: .5,
      showSelectedLabels: true,
      showUnselectedLabels: true,
      type: BottomNavigationBarType.fixed,
      selectedItemColor: darkColor.bottomNavBar.selectedItem,
      unselectedItemColor: darkColor.bottomNavBar.unselectedItem,
      selectedIconTheme: IconThemeData(size: dimensions.sizes.sm.r),
      unselectedIconTheme: IconThemeData(size: dimensions.sizes.sm.r),
      selectedLabelStyle: textStyle.labelSmall,
      unselectedLabelStyle: textStyle.bodySmall,
    );
  }
}
