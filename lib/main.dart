import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shopsy/view/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:shopsy/view/features/dashboard/presentation/bloc/dashboard_bloc.dart';

import 'core/routes/app_route.dart';
import 'global/theme/app_theme.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
        providers: [
          BlocProvider<DashboardBloc>(
              create: (BuildContext context) => DashboardBloc()),
          BlocProvider<CartBloc>(create: (BuildContext context) => CartBloc()),
        ],
        child: MaterialApp.router(
          routerConfig: AppRouter().config(),
          debugShowCheckedModeBanner: false,
          title: 'Shopsy',
          theme: AppTheme.light,
          // darkTheme: AppTheme.dark,
        ));
  }
}
