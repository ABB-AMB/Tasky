import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:tasky/features/navigation/complete_screen.dart';
import 'package:tasky/features/home/home_screen.dart';
import 'package:tasky/features/profile/profile.dart';
import 'package:tasky/features/navigation/todo_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;
  List<Widget> _screens = [
    HomeScreen(),
    TodoScreen(),
    CompleteScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (int value) {
          setState(() {
            _currentIndex = value;
          });
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Color(0xff15B86C),
        items: [
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              "lib/assets/images/home.svg",
              colorFilter:
                  _currentIndex == 0
                      ? ColorFilter.mode(Color(0xff15B86C), BlendMode.srcIn)
                      : ColorFilter.mode(Color(0xffC6C6C6), BlendMode.srcIn),
            ),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              "lib/assets/images/todo.svg",
              colorFilter:
                  _currentIndex == 1
                      ? ColorFilter.mode(Color(0xff15B86C), BlendMode.srcIn)
                      : ColorFilter.mode(Color(0xffC6C6C6), BlendMode.srcIn),
            ),
            label: "ToDO",
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              "lib/assets/images/complete.svg",
              colorFilter:
                  _currentIndex == 2
                      ? ColorFilter.mode(Color(0xff15B86C), BlendMode.srcIn)
                      : ColorFilter.mode(Color(0xffC6C6C6), BlendMode.srcIn),
            ),
            label: "Complete",
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              "lib/assets/images/profile.svg",
              colorFilter:
                  _currentIndex == 3
                      ? ColorFilter.mode(Color(0xff15B86C), BlendMode.srcIn)
                      : ColorFilter.mode(Color(0xffC6C6C6), BlendMode.srcIn),
            ),
            label: "Profile",
          ),
        ],
      ),
      body: SafeArea(child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: _screens[_currentIndex],
      )),
    );
  }
}
