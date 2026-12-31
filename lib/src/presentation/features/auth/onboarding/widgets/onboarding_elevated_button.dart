import 'package:cinephiler/src/presentation/core/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:cinephiler/src/presentation/core/widgets/button_loading_indicator.dart';

import '../controllers/onboarding_controller.dart';

class OnboardingElevatedButton extends StatelessWidget {
  const OnboardingElevatedButton({super.key, required this.onPressed});
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final OnboardingController controller = Get.find<OnboardingController>();

    return SizedBox(
      width: 260.w,
      height: 50.h,
      child: ElevatedButton(
        onPressed: onPressed,
        child: Obx(() {
          if (controller.isLoading) return const ButtonLoadingIndicator();

          return Text(
            'Get Started',
            style: context.textStyle.button.copyWith(
              color: context.color.text.primary
            )
            );
        }),
      ),
    );
  }
}
