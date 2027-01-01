import 'package:cinephiler/src/core/gen/assets.gen.dart';
import 'package:cinephiler/src/presentation/core/theme/theme.dart';
import 'package:flutter/material.dart';

class LoginBackground extends StatelessWidget {
  final Widget child;

  const LoginBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {

    return Stack(
      children: [
        Positioned.fill(
          child: Assets.images.loginBg.image(fit: .cover)
        ),

        Positioned.fill(
          child: Container(
            color: context.color.textFieldFillColor.withValues(alpha: 0.45)
            )
          ),
        
        child,
      ],
    );
  }
}
