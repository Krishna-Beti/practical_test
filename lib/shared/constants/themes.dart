import 'package:flutter/material.dart';
import 'colors.dart';

ThemeData lightTheme = ThemeData(
    scaffoldBackgroundColor: kPrimaryBackgroundColor,
    appBarTheme: AppBarTheme(
      backgroundColor: kPrimaryColor,
    ),
    useMaterial3: false,
);

ThemeData darkTheme = ThemeData.dark(
  useMaterial3: false,
).copyWith(
  scaffoldBackgroundColor: kBlack,
);
