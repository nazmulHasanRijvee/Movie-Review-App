import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../core/routes/routes.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/widgets/movie_app_logo.dart';
import '../controllers/home_controller.dart';

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      centerTitle: false,
      backgroundColor: context.color.primary,

      title: Row(
        mainAxisSize: .min,

        children: [
          context.spacing.md.horizontalSpace,

          MovieAppLogo(width: 50.w, height: 50.h, fit: .contain),

          context.spacing.sm2.horizontalSpace,

          Text(
            'CINEPHILER',
            style: context.textStyle.titleMedium,
          ),
        ],
      ),

      actions: [
        IconButton(
          onPressed: () {
            Get.toNamed(Routes.searchMovie.path);
          },
          icon: Icon(Icons.search, color: context.color.icon),
        ),

        IconButton(
          onPressed: () async {
            final isSuccess = await Get.find<HomeController>().logOut();

            if (!isSuccess) return;

            Get.offAllNamed(Routes.onboarding.path);
          },

          icon: Icon(Icons.exit_to_app_rounded, color: context.color.icon),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
