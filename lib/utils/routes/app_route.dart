import 'package:anim_lab/screens/splash_screen.dart';
import 'package:anim_lab/utils/routes/route_names.dart';
import 'package:go_router/go_router.dart';

class AppRoute {
  final routes = GoRouter(
    initialLocation: RouteNames.splash,
      routes: [
        GoRoute(
            path: RouteNames.splash,
            builder: (context, state) => SplashScreen()
        ),
      ]
  );
}