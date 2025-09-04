
import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/routes/app_route.dart';
import '../theme/colors.dart';
import 'custom_appbar.dart';

@RoutePage()
class ScreenWrapperPage extends StatefulWidget implements AutoRouteWrapper {
  const ScreenWrapperPage({
    super.key,
  });

  @override
  State<ScreenWrapperPage> createState() => _ScaffoldWrapperState();

  @override
  Widget wrappedRoute(BuildContext context) {
    return this;
  }
}

class _ScaffoldWrapperState extends State<ScreenWrapperPage> {
  final appRouter = AppRouter();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        // key:  GlobalKey<ScaffoldState>(),
        // endDrawer: widget.endDrawer,
        // drawer: widget.drawer,
        backgroundColor: Theme.of(context).cardColor,
        // backgroundColor: CustomColors.rgba2552552551,
        appBar:customAppBar(context: context),
        body: SingleChildScrollView(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric( vertical: 10,horizontal: 10),
              child: Column(
                //mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 10,),
                  Text(
                  "",
                    style: Theme.of(context).textTheme.headlineSmall!.copyWith(
          
                        fontWeight: FontWeight.w900),
                    textAlign: TextAlign.right,
                  ),
                  SizedBox(height: 10,),

                  AutoRouter()
                  // Expanded(child: AutoRouter()),
          
                ],
              ),
            ),
          ),
        ));
  }
}
