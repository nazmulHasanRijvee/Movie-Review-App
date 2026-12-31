import 'package:cinephiler/src/presentation/core/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../core/routes/routes.dart';
import '../../../../../core/constants/app_strings.dart';
import '../../../../core/widgets/show_snackbar.dart';
import '../controllers/onboarding_controller.dart';
import '../widgets/onboarding_elevated_button.dart';
import '../widgets/onboarding_stack.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  final _controller = Get.find<OnboardingController>();

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: Column(
        
        children: [
          OnboardingStack(),

          10.verticalSpace,

          buildOnboardingText(context),

          90.verticalSpace,

          OnboardingElevatedButton(onPressed: getToken),
        ],
      ),
    );
  }

  /// Build onboarding text
  Widget buildOnboardingText(BuildContext context) {
    return SizedBox(
      width: 250.w,
      child: Text(
        AppStrings.onboardingText,
        style: context.textStyle.titleMedium,
        textAlign: TextAlign.center,
      ),
    );
  }

  /// Get a new request_token from TMDB when button clicked
  Future<void> getToken() async {
    final isSuccess = await _controller.getRequestToken();

    if (isSuccess) {
      Get.toNamed(Routes.login.path, arguments: _controller.requestToken);
    } else {
      if (!mounted) return;
      
      showSnackBar(
        context: context,
        text: _controller.errorMessage ?? '',
        color: Colors.red,
      );
    }
  }
}
