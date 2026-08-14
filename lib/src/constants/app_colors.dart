// ignore_for_file: public_member_api_docs

import 'package:flutter/material.dart';

class AppColor {
  AppColor._();

  static const lightBlue = Color(0xFF4DA1A9);
  static const borderBlue = Color(0xFF5D779C);
  static const darkBlue = Color(0xFF2E5077);
  static const textBlue = Color(0xFF005A66);
  static const mustard = Color(0xFFE1CE7A);
  static const gold = Color(0xFFD37E18);
  static const grey = Color(0xFF6C6C6C);
  static const green = Color(0xFF38975D);
  static const lightGrey = Color(0xFFE3E3E3);
  static const orange = Color(0xFFDB5A42);
  static const purple = Color(0xFF5F5379);
  static const mainWhite = Color(0xFFF8F7F6);

  static const bluePrimary = Color(0xFF25ACFF);
  static const redPrimary = Color(0xFFFF4756);
  static const yellowPrimary = Color(0xFFFFD446);
  static const blackNeutral = Color(0xFF1E1E1E);
  static const whiteNeutral = Color(0xFFFDFDFD);
  static const whiteBg = Color(0xFFF5F6FA);
  static const whiteInput = Color(0xFFEFEFEF);
  static const lightGreen = Color(0xFFC1F1C1);
  static const lightPink = Color(0xFFFBD1D1);
  static const lightBlack = Color(0xFF6F6F6F);

  static const redUnsuccess = Color(0xFFFBD1D1);
  static const greenFuncional = Color(0xFF60B040);
  static const redFuncional = Color(0xFFE13C4A);
  static const whiteSecondary = Colors.white;
  static const whiteBg2 = Color(0xFFEEEFF1);
  static const blackColor = Color(0xFF1F2533);
  static const redColor = Color(0xFFDB421A);
  static const disabledColor = Color(0xFFD4D4D4);
  static const fontDisabledColor = Color(0xFFBABABA);
  static const offWhite = Color(0xFFF4F4F4);
  static const pompelno = Color(0xFFFF6666);
  static const greyText = Color(0xFF959595);
  static const greyText2 = Color(0xFF898989);

  // Staff (desktop POS) palette — light orange primary with a dark espresso
  // secondary for strong contrast, and a warm cream background.
  static const coffeeOrange = Color(0xFFF4A662);
  static const coffeeEspresso = Color(0xFF3B2314);
  static const coffeeCream = Color(0xFFFFF3E4);

  static const List<List<Color>> gradientColors = [
    [Color(0xFF0093E9), Color(0xFF80D0C7)],
    [Color(0xFFFFD446), Color(0xFFF7CE68)],
    [Color(0xFFEB5965), Color(0xFFFF9AB9)],
    [Color(0xFF00DBDE), Color(0xFFDA6EDB)],
    [Color(0xFFFFE53B), Color(0xFFFF2525)],
    [Color(0xFF85FFBD), Color(0xFFFFFB7D)],
  ];
}

const appColorScheme = ColorScheme(
  brightness: Brightness.light,
  primary: AppColor.darkBlue,
  onPrimary: Colors.white,
  secondary: AppColor.offWhite,
  onSecondary: Colors.black,
  error: AppColor.redColor,
  onError: Colors.white,
  surface: AppColor.offWhite,
  onSurface: Colors.black,
  tertiary: AppColor.pompelno,
  onTertiary: Colors.white,
  surfaceTint: AppColor.offWhite,
);

/// Color scheme for the staff (desktop POS) side of the app: a light,
/// coffee-shop-appropriate orange as the primary color, with a dark
/// espresso secondary chosen for strong contrast against it.
const staffColorScheme = ColorScheme(
  brightness: Brightness.light,
  primary: AppColor.coffeeOrange,
  onPrimary: AppColor.coffeeEspresso,
  secondary: AppColor.coffeeEspresso,
  onSecondary: AppColor.coffeeCream,
  error: AppColor.redColor,
  onError: Colors.white,
  surface: AppColor.coffeeCream,
  onSurface: AppColor.coffeeEspresso,
  tertiary: AppColor.coffeeOrange,
  onTertiary: AppColor.coffeeEspresso,
  surfaceTint: AppColor.coffeeCream,
);
