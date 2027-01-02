import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../data/models/movie_model.dart';
import '../../../../../data/services/network/endpoints.dart';
import '../../../../core/theme/theme.dart';

class MovieCard extends StatelessWidget {
  const MovieCard({super.key, required this.movie, required this.onTap});
  final MovieModel movie;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;

    return GestureDetector(
      onTap: onTap,

      child: Padding(
        padding: EdgeInsets.symmetric(
          vertical: spacing.sm.h,
          horizontal: spacing.md.w,
        ),

        child: Column(
          mainAxisSize: .min,
          crossAxisAlignment: .start,

          children: [
            Container(
              height: 200.h,
              width: 120.w,

              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(context.radius.sm.r),
                image: DecorationImage(
                  image: CachedNetworkImageProvider(
                    /// Replace with CachedNetwork image
                    '${Endpoints.imageBaseUrl}${movie.posterPath}',
                  ),
                  fit: BoxFit.cover,
                ),
              ),
            ),

            SizedBox(height: 10),

            SizedBox(
              width: 120.h,
              child: Text(
                movie.title,
                softWrap: true,
                overflow: TextOverflow.ellipsis,
                style: context.textStyle.labelMedium.copyWith(
                  color: context.color.text.primary.withValues(alpha: 0.8),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
