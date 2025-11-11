import 'package:auto_route/auto_route.dart';
import 'package:dreemz/core/router/app_router.gr.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: FavoriteImagesRoute.page, initial: true),
    AutoRoute(page: SearchImageRoute.page),
  ];
}
