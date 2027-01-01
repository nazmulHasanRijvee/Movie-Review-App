import 'package:cinephiler/src/presentation/core/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/constants/app_strings.dart';
import 'login_button.dart';

class LoginCard extends StatelessWidget {
  const LoginCard({super.key});

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;

    return Card(
      elevation: 10,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30.r)),
      color: context.color.onPrimary.withValues(alpha: 0.45),

      child: Container(
        isAntiAlias: true,
        height: 200.h,
        width: double.maxFinite,

        child: Column(
          children: [
            spacing.xxl.verticalSpace,

            Text(AppStrings.loginText, style: context.textStyle.headLineLarge),

            /// Telling the user to Sign in to continue
            spacing.md.verticalSpace,

            Text(
              AppStrings.signInText,
              style: context.textStyle.bodyLarge.copyWith(
                fontWeight: FontWeight.w600,
                color: Colors.white.withAlpha(200),
              ),
            ),

            spacing.lg2.verticalSpace,

            /// OutLinedButton for starting the OAuth process
            const LoginButton(),
          ],
        ),
      ),
    );
  }
}
