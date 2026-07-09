import 'package:flutter/material.dart';

ThemeData lightMode = ThemeData(
  scaffoldBackgroundColor: Color(0xFFF6F7F9),
  brightness: Brightness.light,
  // Input Field Theme ----------------------------------------------
  inputDecorationTheme: InputDecorationTheme(
    hintStyle: TextStyle(color: Color(0xFF9E9E9E), fontWeight: FontWeight.w400),
    filled: true,
    fillColor: Color(0xFFFFFFFF),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(width: 1, color: Color(0xFFD1DAD6)),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(width: 1, color: Color(0xFFD1DAD6)),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(width: 1, color: Color(0xFFD1DAD6)),
    ),
  ),
  // App Bar Theme ----------------------------------------------
  appBarTheme: AppBarTheme(
    color: Color(0xFFF6F7F9),
    titleTextStyle: TextStyle(
      color: Color(0xff161F1B),
      fontSize: 20,
      fontWeight: FontWeight.w400,
    ),
  ),
  // Switch Theme----------------------------------------------
  switchTheme: SwitchThemeData(
    trackColor: WidgetStateProperty.resolveWith((state) {
      if (state.contains(WidgetState.selected)) {
        return Color(0xff15B86C);
      }
    }),
    thumbColor: WidgetStateProperty.resolveWith((state) {
      if (state.contains(WidgetState.selected)) {
        return Color(0xffFFFCFC);
      }
    }),
  ),
  // Elevated Button Theme----------------------------------------------
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: Color(0xFF15B86C),
      foregroundColor: Color(0xFFFFFFFF),
    ),
  ),
  // Floating Action Bar Theme----------------------------------------------
  floatingActionButtonTheme: FloatingActionButtonThemeData(
    backgroundColor: Color(0xFF15B86C),
    foregroundColor: Color(0xFFFFFFFF),
  ),
  // Bottom Nav Bar Theme ----------------------------------------------
  bottomNavigationBarTheme: BottomNavigationBarThemeData(
    backgroundColor: Colors.white,
    unselectedItemColor: Color(0xff3A4640),
  ),

  //   text theme----------------------------------------------
  textTheme: TextTheme(
    displaySmall: TextStyle(
      color: Color(0xff161F1B),
      fontSize: 20,
      fontWeight: FontWeight.w400,
    ),
    displayMedium: TextStyle(
      color: Color(0xff161F1B),
      fontSize: 24,
      fontWeight: FontWeight.w400,
    ),
    displayLarge: TextStyle(
      color: Color(0xff161F1B),
      fontSize: 32,
      fontWeight: FontWeight.w400,
    ),
    labelMedium: TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w500,
      color: Color(0xFF3A4640),
    ),
    labelLarge: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w500,
      color: Color(0xFF161F1B),
    ),
    titleSmall: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w400,
      color: Color(0xFF15B86C),
    ),

    titleMedium: TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w400,
      color: Color(0xFF161F1B),
      overflow: TextOverflow.ellipsis,
    ),
    titleLarge: TextStyle(
      overflow: TextOverflow.ellipsis,
      decoration: TextDecoration.lineThrough,
      fontSize: 16,
      fontWeight: FontWeight.w400,
      color: Color(0xFFA0A0A0),
    ),
  ),

  colorScheme: ColorScheme.light(
    primaryContainer: Color(0xFFFFFFFF),
    secondary: Color(0xFF161F1B),
  ),
  iconTheme: IconThemeData(color: Color(0xFF161F1B)),
  checkboxTheme: CheckboxThemeData(
    side: BorderSide(width: 2, color: Color(0xFFD1DAD6)),
  ),
  dividerTheme: DividerThemeData(color: Color(0xFFD1DAD6)),
  listTileTheme: ListTileThemeData(
    titleTextStyle: TextStyle(color: Color(0xFF161F1B), fontSize: 16),
  ),
  textSelectionTheme: TextSelectionThemeData(
    cursorColor: Colors.black,
    selectionColor: Color(0xFFA8A8A8),
    selectionHandleColor: Colors.black,
  ),
  popupMenuTheme: PopupMenuThemeData(
    color: Color(0xFFFFFFFF),
    labelTextStyle: WidgetStateProperty.all(
      TextStyle(color: Color(0xFF161F1B), fontSize: 16),
    ),
    elevation: 10,
    shadowColor: Colors.green,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
  ),
  dialogTheme: DialogThemeData(
    titleTextStyle: TextStyle(fontSize: 20, color: Colors.black),
    contentTextStyle: TextStyle(fontSize: 14, color: Colors.black),
    backgroundColor: Color(0xFFE7E7E7),
    elevation: 10,
    shadowColor: Colors.green,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
  ),
    bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: Colors.white
    )
);
