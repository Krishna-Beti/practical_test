import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:practical_test/shared/constants/miscellaneous.dart';
/// Slide from right to left (default transition)
const slideRightBegin = Offset(1.0, 0.0);
const slideRightEnd = Offset.zero;
const slideRightCurve = Curves.easeIn;

final slideRightTween = Tween(begin: slideRightBegin, end: slideRightEnd)
    .chain(CurveTween(curve: slideRightCurve));

/// Slide from bottom to top (for search screen)
const slideUpBegin = Offset(0.0, 1.0);
const slideUpEnd = Offset.zero;
const slideUpCurve = Curves.easeOut;

final slideUpTween = Tween(begin: slideUpBegin, end: slideUpEnd)
    .chain(CurveTween(curve: slideUpCurve));

/// Enum to specify transition type
enum TransitionType {
  slideRight,
  slideUp,
}

/// Generic slide transition builder
Widget slideTransition(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
    TransitionType type) {
  final tween = type == TransitionType.slideUp
      ? slideUpTween
      : slideRightTween;

  final offsetAnimation = animation.drive(tween);
  return SlideTransition(
    position: offsetAnimation,
    child: child,
  );
}

/// Creates a custom transition page with specified transition type
CustomTransitionPage createCustomTransitionPage(
    GoRouterState state,
    Widget child,
    {TransitionType transitionType = TransitionType.slideRight}) {
  return CustomTransitionPage(
    key: state.pageKey,
    transitionDuration: kNavigationDuration,
    reverseTransitionDuration: kNavigationDuration,
    child: child,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return slideTransition(
          context, animation, secondaryAnimation, child, transitionType);
    },
  );
}
