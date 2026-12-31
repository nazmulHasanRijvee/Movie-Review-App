import 'package:cinephiler/src/core/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:cinephiler/src/presentation/core/widgets/movie_app_logo.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OnboardingStack extends StatelessWidget {
  const OnboardingStack({super.key});

  @override
  Widget build(BuildContext context) {

    return SizedBox(
      width: double.infinity,
      height: 500.h,

      child: Stack(
        fit: StackFit.expand,

        children: [
          Assets.images.banner.image(fit: .cover),

          Positioned(
            top: 300.h,
            left: MediaQuery.sizeOf(context).width / 3.8,
            child: MovieAppLogo(
              width: 180.w,
              height: 180.h
              ),
          ),
        ],
      ),
    );
  }

}
