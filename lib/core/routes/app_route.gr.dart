// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i4;
import 'package:flutter/material.dart' as _i5;
import 'package:shopsy/global/shared_widget/scaffold_wrapper.dart' as _i3;
import 'package:shopsy/view/features/cart/presentation/pages/cart_page.dart'
    as _i1;
import 'package:shopsy/view/features/dashboard/presentation/pages/dashboard_page.dart'
    as _i2;

abstract class $AppRouter extends _i4.RootStackRouter {
  $AppRouter({super.navigatorKey});

  @override
  final Map<String, _i4.PageFactory> pagesMap = {
    CartRoute.name: (routeData) {
      return _i4.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i1.CartPage(),
      );
    },
    DashboardRoute.name: (routeData) {
      final args = routeData.argsAs<DashboardRouteArgs>(
          orElse: () => const DashboardRouteArgs());
      return _i4.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: _i2.DashboardPage(key: args.key),
      );
    },
    RouteWrapperRoute.name: (routeData) {
      return _i4.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: _i4.WrappedRoute(child: const _i3.ScreenWrapperPage()),
      );
    },
  };
}

/// generated route for
/// [_i1.CartPage]
class CartRoute extends _i4.PageRouteInfo<void> {
  const CartRoute({List<_i4.PageRouteInfo>? children})
      : super(
          CartRoute.name,
          initialChildren: children,
        );

  static const String name = 'CartRoute';

  static const _i4.PageInfo<void> page = _i4.PageInfo<void>(name);
}

/// generated route for
/// [_i2.DashboardPage]
class DashboardRoute extends _i4.PageRouteInfo<DashboardRouteArgs> {
  DashboardRoute({
    _i5.Key? key,
    List<_i4.PageRouteInfo>? children,
  }) : super(
          DashboardRoute.name,
          args: DashboardRouteArgs(key: key),
          initialChildren: children,
        );

  static const String name = 'DashboardRoute';

  static const _i4.PageInfo<DashboardRouteArgs> page =
      _i4.PageInfo<DashboardRouteArgs>(name);
}

class DashboardRouteArgs {
  const DashboardRouteArgs({this.key});

  final _i5.Key? key;

  @override
  String toString() {
    return 'DashboardRouteArgs{key: $key}';
  }
}

/// generated route for
/// [_i3.ScreenWrapperPage]
class RouteWrapperRoute extends _i4.PageRouteInfo<void> {
  const RouteWrapperRoute({List<_i4.PageRouteInfo>? children})
      : super(
          RouteWrapperRoute.name,
          initialChildren: children,
        );

  static const String name = 'RouteWrapperRoute';

  static const _i4.PageInfo<void> page = _i4.PageInfo<void>(name);
}
