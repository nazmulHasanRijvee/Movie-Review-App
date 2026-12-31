// class AppRoutes {
//   static const splash = '/splash';
//   static const onboarding = '/onboarding';
//   static const login = '/login';
//   static const home = '/home';
//   static const movieDetails = '/movie-details';
//   static const searchMovie = '/search-movie';
//   static const profile = '/profile/:userId'; // dynamic
//   static const notFound = '/404';
// }

enum Routes {
  splash('/splash'),
  onboarding('/oboarding'),
  login('/login'),
  home('/home'),
  movieDetails('/movie-details'),
  searchMovie('/search-movie'),
  profile('/profile/:userId'), // dynamic
  notFound('/404');

  const Routes(this.path);
  final String path;
}
