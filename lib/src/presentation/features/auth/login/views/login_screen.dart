import 'package:cinephiler/src/presentation/core/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/login_background.dart';
import '../widgets/login_card.dart';
import '../../../../core/widgets/movie_app_logo.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;

    return LoginBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,

        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 18.w),

          child: Center(
            child: Column(
              mainAxisAlignment: .end,

              children: [
                spacing.xxl2.verticalSpace,

                buildTopRow(context),

                const Spacer(),

                const LoginCard(),

                spacing.offset.verticalSpace,
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// A Row at the top to show the app logo and name
  Row buildTopRow(BuildContext context) {
    final sizes = context.sizes;

    return Row(
      spacing: 10.w,
      children: [
        SizedBox(
          height: sizes.xl.h,
          child: MovieAppLogo(width: sizes.xl.w, height: sizes.xl.h)
        ),

        Text(
          'CINEPHILER',
          style: context.textStyle.brand
        ),
      ],
    );
  }
}
