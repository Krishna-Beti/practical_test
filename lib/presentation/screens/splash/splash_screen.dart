import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:practical_test/shared/constants/colors.dart';
import 'package:practical_test/shared/navigation/routes.dart';
import 'package:practical_test/shared/utils/textstyles/textstyles.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    navigateToHome();
  }

  void navigateToHome() async {
    await Future.delayed(const Duration(seconds: 2));
    context.go(homeRoute);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBlack,
      body: Center(
        child: Text("Splash Screen", style: text14w500White,),
      ),
    );
  }

}
