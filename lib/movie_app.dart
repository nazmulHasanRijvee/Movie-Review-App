import 'package:cinephiler/src/presentation/core/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';

import 'src/presentation/core/app_bindings/app_bindings.dart';
import 'src/presentation/core/routes/app_pages.dart';
import 'src/presentation/core/routes/routes.dart';

class MovieApp extends StatelessWidget {
  const MovieApp({super.key});

  // This widget is the root of our application.
  @override
  Widget build(BuildContext context) {

    return ScreenUtilInit(
      designSize: const Size(360, 800),
      minTextAdapt: true,
      splitScreenMode: true,

      builder: (BuildContext context, Widget? child) {
        return GetMaterialApp(
          title: 'Movie Review',
          debugShowCheckedModeBanner: true,
          theme: context.lightTheme,
          darkTheme: context.darkTheme,
          themeMode: ThemeMode.system,
          initialRoute: Routes.splash.path,
          initialBinding: AppBindings(),
          getPages: AppPages.routes,
        );
      },
    );
  }
}
