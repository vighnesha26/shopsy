import 'package:auto_route/auto_route.dart';

import 'app_route.gr.dart';

@AutoRouterConfig()
class AppRouter extends $AppRouter {
  @override
  List<CustomRoute> get routes => [
        CustomRoute(page: OnboardingRoute.page, initial: true),
        CustomRoute(page: SignInRoute.page),
        CustomRoute(page: DashboardRoute.page),
        CustomRoute(page: ProductDetailRoute.page),
        CustomRoute(
          page: RouteWrapperRoute.page,
          children: [
            CustomRoute(page: CartRoute.page),
          ],
        ),
      ];
}
