import 'package:cinephiler/src/presentation/core/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

import '../../../../core/routes/routes.dart';
import '../../../../../core/constants/app_strings.dart';
import '../controllers/login_controller.dart';
import '../../../../core/widgets/button_loading_indicator.dart';

class LoginButton extends StatefulWidget {
  const LoginButton({super.key});

  @override
  State<LoginButton> createState() => _LoginButtonState();
}

class _LoginButtonState extends State<LoginButton> {
  final controller = Get.find<LoginController>();

  @override
  Widget build(BuildContext context) {

    return SizedBox(
      width: 260.w,
      height: 50.h,

      child: Obx(
        () => OutlinedButton(
          onPressed: controller.isLoading ? null : onPressed,
          
          child: controller.isLoading
              ? const ButtonLoadingIndicator()
              : Text(
                  AppStrings.loginText,
                  style: context.textStyle.button.copyWith(
                    color: context.color.text.primary
                  ),
                ),
        ),
      ),
    );
  }

  /// When Button is pressed, launches the Authentication URL for OAuth
  // if succeeds then navigate to the HomeScreen
  Future<void> onPressed() async {
    final requestToken = Get.arguments as String;

    final isSuccess = await controller.startAuthentication(requestToken);

    if (isSuccess) {

      Get.offAllNamed(Routes.home.path);
    }
  }
}
