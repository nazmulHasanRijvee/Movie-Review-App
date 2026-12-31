import 'package:get/get.dart';

import '../../features/auth/login/bindings/login_bindings.dart';
import '../../features/auth/onboarding/bindings/onboarding_bindings.dart';
import '../../features/auth/login/views/login_screen.dart';
import '../../features/auth/onboarding/views/onboarding_screen.dart';
import '../../features/home/bindings/home_bindings.dart';
import '../../features/home/views/home_screen.dart';
import '../../features/movie_details/bindings/movie_details_bindings.dart';
import '../../features/movie_details/views/movie_details_screen.dart';
import '../../features/search_movie/bindings/search_bindings.dart';
import '../../features/search_movie/views/search_screen.dart';
import '../../features/splash/views/splash_screen.dart';
import '../middlewares/auth_middleware.dart';
import 'app_routes.dart';

class AppPages {
  static final List<GetPage> routes = [
    GetPage(
      name: Routes.splash.path,
      page: () => const SplashScreen()
    ),

    GetPage(
      name: Routes.onboarding.path,
      page: () => const OnBoardingScreen(),
      binding: OnboardingBindings(),
    ),

    GetPage(
      name: Routes.login.path,
      page: () => const LoginScreen(),
      binding: LoginBindings(),
    ),

    GetPage(
      name: Routes.home.path,
      page: () => const HomeScreen(),
      binding: HomeBindings(),
      middlewares: [AuthMiddleware()],
    ),

    GetPage(
      name: Routes.movieDetails.path,
      page: () => const MovieDetailsScreen(),
      binding: MovieDetailsBindings(),
      middlewares: [AuthMiddleware()],
    ),
    
    GetPage(
      name: Routes.searchMovie.path,
      page: () => const SearchScreen(),
      binding: SearchBindings(),
      middlewares: [AuthMiddleware()],
    ),
  ];
}
