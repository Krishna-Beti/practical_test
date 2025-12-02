import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'transition.dart';

GoRoute createGoRoute(String path, Widget child, {TransitionType transitionType = TransitionType.slideRight}) {
  return GoRoute(
    path: path,
    pageBuilder: (ctx, state) => createCustomTransitionPage(state, child, transitionType: transitionType),
  );
}

GoRoute createGoRouteWithParams(
    String path, Widget Function(Map<String, dynamic> extra) builder,{TransitionType transitionType = TransitionType.slideRight}) {
  return GoRoute(
    path: path,
    pageBuilder: (ctx, state) {
      final extra = state.extra as Map<String, dynamic>;
      return createCustomTransitionPage(state, builder(extra), transitionType: transitionType);
    },
  );
}

GoRoute createGoRouteWithOptionalParams(
    String path, Widget Function(Map<String, dynamic>? extra) builder, {bool Function(BuildContext, GoRouterState)? onExit, TransitionType transitionType = TransitionType.slideRight}) {
  return GoRoute(
    path: path,
    onExit: onExit,
    pageBuilder: (ctx, state) {
      final extra = state.extra as Map<String, dynamic>?;
      return createCustomTransitionPage(state, builder(extra), transitionType: transitionType);
    },

  );
}