import 'package:cinephiler/src/presentation/core/theme/theme.dart';
import 'package:cinephiler/src/presentation/features/home/home_screen/widgets/greeting_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../data/models/movie_model.dart';
import '../../../../../data/models/user_model.dart';
import '../../../../../data/repositories/auth_repository_impl.dart';
import '../../../../core/routes/routes.dart';
import '../controllers/home_controller.dart';
import '../widgets/home_app_bar.dart';
import '../widgets/movie_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final controller = Get.find<HomeController>();
  UserModel? get user => Get.find<AuthRepositoryImpl>().user;

  @override
  void initState() {
    super.initState();

    controller.fetchMovies();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.color.primary,

      appBar: HomeAppBar(),

      body: Obx(() {
        if (controller.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        return SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.w),
            child: Column(
              crossAxisAlignment: .start,

              children: [
                context.spacing.xl.verticalSpace,

                GreetingText(userName: user?.name),

                context.spacing.xxl.verticalSpace,

                ..._buildList(
                  context,
                  'New Releases',
                  controller.newlyReleased,
                ),

                ..._buildList(
                  context,
                  'Trending Movies',
                  controller.trendingMovies,
                ),

                ..._buildList(context, 'Upcoming Movies', controller.upcoming),
              ],
            ),
          ),
        );
      }),
    );
  }

  List<Widget> _buildList(
    BuildContext context,
    String title,
    List<MovieModel> data,
  ) {
    return [
      Padding(
        padding: EdgeInsets.only(left: 14.0),
        child: Text(
          title,

          style: context.textStyle.titleSmall
        ),
      ),

      // const SizedBox(height: 5),
      context.spacing.sm2.verticalSpace,

      SizedBox(
        height: 270.h,
        child: ListView.builder(
          padding: .zero,
          scrollDirection: Axis.horizontal,
          itemCount: data.length,
          itemBuilder: (BuildContext context, int index) {
            return MovieCard(
              movie: data[index],

              onTap: () {
                Get.toNamed(Routes.movieDetails.path, arguments: data[index]);
              },
            );
          },
        ),
      ),
    ];
  }
}
