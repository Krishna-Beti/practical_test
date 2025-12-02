import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:practical_test/presentation/screens/home/home_screen.dart';
import 'package:practical_test/presentation/screens/post_details/post_details_screen.dart';
import 'package:practical_test/presentation/screens/splash/splash_screen.dart';
import 'package:practical_test/shared/navigation/routes.dart';

import 'navigation_types.dart';

GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

final router = GoRouter(
  navigatorKey: navigatorKey,
  initialLocation: splashRoute,
  routes: [
    createGoRoute(splashRoute, SplashScreen()),
    createGoRoute(homeRoute, HomeScreen()),

    createGoRouteWithParams(postDetailsRoute, (extra) => PostDetailsScreen(postId: extra['postId']),)
  ],
);
