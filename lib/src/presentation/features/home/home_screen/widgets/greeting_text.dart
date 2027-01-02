import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/theme.dart';

class GreetingText extends StatelessWidget {

  const GreetingText({super.key, required this.userName});
  final String? userName;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 14.0.w),
      child: Column(
        mainAxisSize: .min,
        crossAxisAlignment: .start,

        children: [
          RichText(
            text: TextSpan(
              text: 'Welcome Back, ',
              style: context.textStyle.titleMedium,
              children: [
                TextSpan(
                  text: userName ?? 'Stranger',
                  style: context.textStyle.titleMedium.copyWith(
                    color: context.color.accent.yellowLight,
                  ),
                ),
                TextSpan(text: '!',),
              ],
            ),
          ),

          context.spacing.sm.verticalSpace,

          Text(
            'Review or log film you\'ve watched',
            style: context.textStyle.labelLarge.copyWith(
              color: context.color.text.primary.withValues(alpha: 0.8),
            ),
          ),
        ],
      ),
    );
  }

}