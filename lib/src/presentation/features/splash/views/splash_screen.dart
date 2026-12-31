import 'package:cinephiler/src/data/services/network/auth/token_manager.dart';
import 'package:cinephiler/src/presentation/core/widgets/movie_app_logo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../core/routes/routes.dart';
import '../../../../core/constants/app_strings.dart';
// import '../../../core/services/deep_link_services.dart';
import '../../../core/theme/theme.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 2),
    );

    _fadeAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    _animationController.forward();

    //Get.find<DeepLinkServices>().initialize();

    Future.delayed(const Duration(seconds: 3), _moveTo);
  }

  Future<void> _moveTo() async {
    final isLoggedIn = await Get.find<TokenManager>().hasSession;

    if (isLoggedIn) {
      Get.offNamed(Routes.home.path);
    } else {
      Get.offNamed(Routes.onboarding.path);
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final sizes = context.sizes;

    return Scaffold(
      backgroundColor: context.color.primary,

      body: Center(
        child: FadeTransition(
          opacity: _fadeAnimation,

          child: Column(
            spacing: context.spacing.xl.h,
            mainAxisSize: MainAxisSize.min,

            children: [
              MovieAppLogo(
                width: sizes.xxl.w,
                height: sizes.xxl.h
              ),

              Text(AppStrings.appName, style: context.textStyle.brand),
            ],
          ),
        ),
      ),
    );
  }
}
