import 'package:auto_route/auto_route.dart';
import 'package:auto_route/src/route/auto_route_config.dart';

import 'app_route.gr.dart';

@AutoRouterConfig()
class AppRouter extends $AppRouter {
  @override
  List<CustomRoute> get routes => [
    // add your routes here

        CustomRoute(page: RouteWrapperRoute.page, initial:true,children: [
          CustomRoute(page: DashboardRoute.page,initial: true),
          CustomRoute(page: CartRoute.page),
        ])



      ];
  @override
  List<AutoRouteGuard> get guards => [];
}
