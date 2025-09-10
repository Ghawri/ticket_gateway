import 'package:flutter/material.dart';
import 'package:ticket_gateway/utils/themes/custom_themes/appbar_theme.dart';
import 'package:ticket_gateway/utils/themes/custom_themes/bottom_sheet_theme.dart';
import 'package:ticket_gateway/utils/themes/custom_themes/checkbox_theme.dart';
import 'package:ticket_gateway/utils/themes/custom_themes/chip_theme.dart';
import 'package:ticket_gateway/utils/themes/custom_themes/elevated_button_theme.dart';
import 'package:ticket_gateway/utils/themes/custom_themes/outline_button_theme.dart';
import 'package:ticket_gateway/utils/themes/custom_themes/text_field_theme.dart';
import 'package:ticket_gateway/utils/themes/custom_themes/text_theme.dart';

class TAppTheme {
  TAppTheme._();

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    primaryColor: Colors.blue,
    scaffoldBackgroundColor: Colors.white,
    textTheme: TTextTheme.lightTextTheme,
    chipTheme: TChipTheme.lightChipTheme,
    appBarTheme: TAppBarTheme.lightAppBarTheme,
    checkboxTheme: TCheckBoxTheme.lightCheckBoxTheme,
    bottomSheetTheme: TBottomSheetTheme.lightBottomSheetTheme,
    elevatedButtonTheme: TElevatedThemeButton.lightElevatedButtonTheme,
    outlinedButtonTheme: TOutLinedButtonTheme.lightOutlinedButtonThemeData,
    inputDecorationTheme: TTextFormFieldTheme.lightInputDecorationTheme,
    

    
  );
  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    primaryColor: Colors.blue,
    scaffoldBackgroundColor: Colors.black,
    textTheme: TTextTheme.darkTextTheme,
    chipTheme: TChipTheme.darkChipTheme,
    appBarTheme: TAppBarTheme.darkAppBarTheme,
    checkboxTheme: TCheckBoxTheme.darkCheckBoxTheme,
    bottomSheetTheme: TBottomSheetTheme.darkBottomSheetTheme,
    elevatedButtonTheme: TElevatedThemeButton.darkElevatedButtonTheme,
    outlinedButtonTheme: TOutLinedButtonTheme.darkOutlinedButtonThemeData,
    inputDecorationTheme: TTextFormFieldTheme.darkInputDecorationTheme,
  );
}
