import 'package:anim_lab/screens/dashboard_screen.dart';
import 'package:anim_lab/screens/implicit/animated_container_demo.dart';
import 'package:anim_lab/screens/implicit/animated_opacity_demo.dart';
import 'package:anim_lab/screens/splash_screen.dart';
import 'package:anim_lab/utils/routes/route_names.dart';
import 'package:go_router/go_router.dart';

class AppRoute {
  static final routes = GoRouter(
    initialLocation: RouteNames.splash,
      routes: [
        GoRoute(
            path: RouteNames.splash,
            builder: (context, state) => SplashScreen()
        ),
        GoRoute(
            path: RouteNames.dashboard,
            builder: (context, state) => DashboardScreen()
        ),
        GoRoute(
            path: RouteNames.animatedContainerDemo,
            builder: (context, state) {
              final data = state.extra as Map;
              return AnimatedContainerDemo(title: data["title"],);
            }
        ),
        GoRoute(
            path: RouteNames.animatedOpacityDemo,
            builder: (context, state) {
              final data = state.extra as Map;
              return AnimatedOpacityDemo(title: data["title"],);
            }
        ),
      ]
  );
}