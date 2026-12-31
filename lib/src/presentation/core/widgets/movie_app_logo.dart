import 'package:cinephiler/src/core/gen/assets.gen.dart';
import 'package:flutter/material.dart';

class MovieAppLogo extends StatelessWidget {
  const MovieAppLogo({super.key, required this.width, required this.height});
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Assets.images.movieAppLogo.image(fit: .cover);
  }
}
