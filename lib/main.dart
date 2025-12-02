import 'dart:io';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:practical_test/data/local_storage_service/local_db_helper.dart';
import 'package:practical_test/domain/providers/home_provider.dart';
import 'package:practical_test/domain/providers/post_details_provider.dart';
import 'package:practical_test/shared/constants/colors.dart';
import 'package:practical_test/shared/constants/themes.dart';
import 'package:provider/provider.dart';
import 'package:toastification/toastification.dart';
import 'domain/providers/locale_provider.dart';
import 'l10n/app_localizations.dart';
import 'shared/navigation/app_router.dart';
import 'shared/constants/miscellaneous.dart';
import 'package:flutter/material.dart';
import 'shared/utils/responsive_manager.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await DBHelper.instance.initDB();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LocaleProvider()),
        ChangeNotifierProvider(create: (_) => HomeProvider()),
        ChangeNotifierProvider(create: (_) => PostDetailsProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    ResponsiveManager.init(context);
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle.light.copyWith(statusBarColor: kTransparent),
    );
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
    return Consumer<LocaleProvider>(
      builder: (BuildContext context, localeProvider, Widget? child) {
        return ToastificationWrapper(
          config: const ToastificationConfig(
            animationDuration: kToastAnimationDuration,
          ),
          child: ScreenUtilInit(
            designSize: const Size(390, 844),
            minTextAdapt: true,
            splitScreenMode: false,
            builder: (context, child) {
              return MaterialApp.router(
                debugShowCheckedModeBanner: false,
                routerConfig: router,
                themeMode: ThemeMode.light,
                theme: lightTheme,
                themeAnimationCurve: Curves.easeIn,
                supportedLocales: AppLocalizations.supportedLocales,
                localizationsDelegates: AppLocalizations.localizationsDelegates,
                locale: localeProvider.locale,
              );
            },
          ),
        );
      },
    );
  }
}