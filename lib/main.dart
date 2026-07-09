import 'package:flutter/material.dart';
import 'package:tasky/Screens/login_screen.dart';
import 'package:tasky/Screens/main_screen.dart';
import 'package:tasky/services/preferences_manager.dart';
import 'package:tasky/theme/dark_theme.dart';
import 'package:tasky/theme/light_theme.dart';
import 'package:tasky/theme/theme_controller.dart';
void main()async {
  WidgetsFlutterBinding.ensureInitialized();
  await PreferencesManager().init();
  await ThemeController().init();
  String? userName = PreferencesManager().getString("userName");
  runApp( MyApp(userName: userName));

}

class MyApp extends StatelessWidget {
   const MyApp({super.key , required this.userName});
 final String? userName;
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: ThemeController.themeNotifier,
      builder: (context ,ThemeMode value , Widget? child){
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Tasky',
          theme: lightMode,
          darkTheme: darkMode,
          themeMode:value,
          home: userName == null ?   LoginScreen() : MainScreen(),
        );
      },
    );
    // This is the theme of your application.
  }
}


