import 'package:cinephiler/src/core/gen/assets.gen.dart';
import 'package:flutter/material.dart';

class MovieAppLogo extends StatelessWidget {
  const MovieAppLogo({
    super.key,
    required this.width,
    required this.height,
    this.fit = .cover,
  });
  final double width;
  final double height;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    return Assets.images.movieAppLogo.image(
      width: width,
      height: height,
      fit: fit,
    );
  }
}
