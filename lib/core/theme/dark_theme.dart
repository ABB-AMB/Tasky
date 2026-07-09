import 'package:flutter/material.dart';

ThemeData darkMode = ThemeData(
  scaffoldBackgroundColor: Color(0xFF181818),
  brightness: Brightness.dark,
  // Input Field Theme ----------------------------------------------
  inputDecorationTheme: InputDecorationTheme(
    hintStyle: TextStyle(color: Color(0xFF6D6D6D), fontWeight: FontWeight.w400),
    filled: true,
    fillColor: Color(0xFF282828),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide.none,
    ),
  ),
  appBarTheme: AppBarTheme(
    color: Colors.black,
    titleTextStyle: TextStyle(
      color: Color(0xffFFFCFC),
      fontSize: 20,
      fontWeight: FontWeight.w400,
    ),
  ),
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
  useMaterial3: true,
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      foregroundColor: Color(0xFFFFFCFC),
      backgroundColor: Color(0xFF15B86C),
      textStyle: TextStyle(color: Colors.white),
    ),
  ),
  floatingActionButtonTheme: FloatingActionButtonThemeData(
    backgroundColor: Color(0xFF15B86C),
    foregroundColor: Color(0xFFFFFFFF),
  ),

  bottomNavigationBarTheme: BottomNavigationBarThemeData(
    backgroundColor: Color(0xFF181818),
    unselectedItemColor: Color(0xFFC6C6C6),
  ),

  textTheme: TextTheme(
    displaySmall: TextStyle(
      color: Color(0xffFFFCFC),
      fontSize: 20,
      fontWeight: FontWeight.w400,
    ),
    displayMedium: TextStyle(
      color: Color(0xffFFFCFC),
      fontSize: 24,
      fontWeight: FontWeight.w400,
    ),
    displayLarge: TextStyle(
      color: Color(0xffFFFCFC),
      fontSize: 32,
      fontWeight: FontWeight.w400,
    ),
    labelLarge: TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w500,
      color: Colors.white,
    ),
    labelMedium: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w500,
      color: Colors.white,
    ),
    titleSmall: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w400,
      color: Color(0xFF15B86C),
    ),

    titleMedium: TextStyle(
      overflow: TextOverflow.ellipsis,
      fontSize: 16,
      fontWeight: FontWeight.w400,
      color: Color(0xFFFFFCFC),
    ),
    titleLarge: TextStyle(
      overflow: TextOverflow.ellipsis,
      decoration: TextDecoration.lineThrough,
      fontSize: 16,
      fontWeight: FontWeight.w400,
      color: Color(0xFFA0A0A0),
    ),
  ),
  colorScheme: ColorScheme.dark(
    primaryContainer: Color(0xFF282828),
    secondary: Color(0xFFFFFCFC),
  ),
  dividerTheme: DividerThemeData(color: Color(0xFF6E6E6E)),
  iconTheme: IconThemeData(color: Color(0xFFFFFCFC)),
  checkboxTheme: CheckboxThemeData(
    side: BorderSide(width: 2, color: Color(0xFF6E6E6E)),
  ),
  listTileTheme: ListTileThemeData(
    titleTextStyle: TextStyle(color: Color(0xFFFFFCFC), fontSize: 16),
  ),
  textSelectionTheme: TextSelectionThemeData(
    cursorColor: Colors.white,
    selectionColor: Color(0xFFD9D8D8),
    selectionHandleColor: Colors.white,
  ),
  popupMenuTheme: PopupMenuThemeData(
    color: Color(0xFF282828),
    textStyle: TextStyle(color: Color(0xFFFFFCFC), fontSize: 16),
    elevation: 10,
    shadowColor: Colors.green,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
  ),
  dialogTheme: DialogThemeData(
    titleTextStyle: TextStyle(fontSize: 20, color: Colors.white),
    contentTextStyle: TextStyle(fontSize: 14, color: Colors.white),
    backgroundColor: Color(0xFF282828),
    elevation: 10,
    shadowColor: Colors.green,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
  ),
  bottomSheetTheme: BottomSheetThemeData(
    backgroundColor: Colors.black
  )
);
