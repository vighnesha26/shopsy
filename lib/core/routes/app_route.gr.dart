// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i7;
import 'package:flutter/material.dart' as _i8;
import 'package:shopsy/global/shared_widget/scaffold_wrapper.dart' as _i6;
import 'package:shopsy/view/features/auth/presentation/pages/sign_in_page.dart'
    as _i5;
import 'package:shopsy/view/features/cart/presentation/pages/cart_page.dart'
    as _i1;
import 'package:shopsy/view/features/dashboard/presentation/pages/dashboard_page.dart'
    as _i2;
import 'package:shopsy/view/features/dashboard/presentation/pages/product_detail_page.dart'
    as _i4;
import 'package:shopsy/view/features/onboarding/presentation/pages/onboarding_page.dart'
    as _i3;

abstract class $AppRouter extends _i7.RootStackRouter {
  $AppRouter({super.navigatorKey});

  @override
  final Map<String, _i7.PageFactory> pagesMap = {
    CartRoute.name: (routeData) {
      return _i7.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i1.CartPage(),
      );
    },
    DashboardRoute.name: (routeData) {
      final args = routeData.argsAs<DashboardRouteArgs>(
        orElse: () => const DashboardRouteArgs(),
      );
      return _i7.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: _i2.DashboardPage(key: args.key),
      );
    },
    OnboardingRoute.name: (routeData) {
      return _i7.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i3.OnboardingPage(),
      );
    },
    ProductDetailRoute.name: (routeData) {
      final args = routeData.argsAs<ProductDetailRouteArgs>();
      return _i7.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: _i4.ProductDetailPage(
          key: args.key,
          productIndex: args.productIndex,
        ),
      );
    },
    RouteWrapperRoute.name: (routeData) {
      return _i7.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: _i7.WrappedRoute(child: const _i6.ScreenWrapperPage()),
      );
    },
    SignInRoute.name: (routeData) {
      return _i7.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i5.SignInPage(),
      );
    },
  };
}

/// generated route for
/// [_i1.CartPage]
class CartRoute extends _i7.PageRouteInfo<void> {
  const CartRoute({List<_i7.PageRouteInfo>? children})
      : super(
          CartRoute.name,
          initialChildren: children,
        );

  static const String name = 'CartRoute';

  static const _i7.PageInfo<void> page = _i7.PageInfo<void>(name);
}

/// generated route for
/// [_i2.DashboardPage]
class DashboardRoute extends _i7.PageRouteInfo<DashboardRouteArgs> {
  DashboardRoute({
    _i8.Key? key,
    List<_i7.PageRouteInfo>? children,
  }) : super(
          DashboardRoute.name,
          args: DashboardRouteArgs(key: key),
          initialChildren: children,
        );

  static const String name = 'DashboardRoute';

  static const _i7.PageInfo<DashboardRouteArgs> page =
      _i7.PageInfo<DashboardRouteArgs>(name);
}

class DashboardRouteArgs {
  const DashboardRouteArgs({this.key});

  final _i8.Key? key;

  @override
  String toString() {
    return 'DashboardRouteArgs{key: $key}';
  }
}

/// generated route for
/// [_i3.OnboardingPage]
class OnboardingRoute extends _i7.PageRouteInfo<void> {
  const OnboardingRoute({List<_i7.PageRouteInfo>? children})
      : super(
          OnboardingRoute.name,
          initialChildren: children,
        );

  static const String name = 'OnboardingRoute';

  static const _i7.PageInfo<void> page = _i7.PageInfo<void>(name);
}

/// generated route for
/// [_i4.ProductDetailPage]
class ProductDetailRoute extends _i7.PageRouteInfo<ProductDetailRouteArgs> {
  ProductDetailRoute({
    _i8.Key? key,
    required int productIndex,
    List<_i7.PageRouteInfo>? children,
  }) : super(
          ProductDetailRoute.name,
          args: ProductDetailRouteArgs(
            key: key,
            productIndex: productIndex,
          ),
          initialChildren: children,
        );

  static const String name = 'ProductDetailRoute';

  static const _i7.PageInfo<ProductDetailRouteArgs> page =
      _i7.PageInfo<ProductDetailRouteArgs>(name);
}

class ProductDetailRouteArgs {
  const ProductDetailRouteArgs({
    this.key,
    required this.productIndex,
  });

  final _i8.Key? key;
  final int productIndex;

  @override
  String toString() {
    return 'ProductDetailRouteArgs{key: $key, productIndex: $productIndex}';
  }
}

/// generated route for
/// [_i6.ScreenWrapperPage]
class RouteWrapperRoute extends _i7.PageRouteInfo<void> {
  const RouteWrapperRoute({List<_i7.PageRouteInfo>? children})
      : super(
          RouteWrapperRoute.name,
          initialChildren: children,
        );

  static const String name = 'RouteWrapperRoute';

  static const _i7.PageInfo<void> page = _i7.PageInfo<void>(name);
}

/// generated route for
/// [_i5.SignInPage]
class SignInRoute extends _i7.PageRouteInfo<void> {
  const SignInRoute({List<_i7.PageRouteInfo>? children})
      : super(
          SignInRoute.name,
          initialChildren: children,
        );

  static const String name = 'SignInRoute';

  static const _i7.PageInfo<void> page = _i7.PageInfo<void>(name);
}
