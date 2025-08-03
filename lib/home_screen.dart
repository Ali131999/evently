import 'package:enently/nav_bar_icons.dart';
import 'package:enently/widgets/create_event_screen.dart';
import 'package:flutter/material.dart';

import 'tabs/home/home_tab.dart';
import 'tabs/love/love_tab.dart';
import 'tabs/map/map_tab.dart';
import 'tabs/profile/profile_tab.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  static const String routeName = "home_screen";

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;
  List<Widget> taps = [HomeTab(), MapTab(), LoveTab(), ProfileTab()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: taps[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        onTap: (Index) {
          if (currentIndex == Index) return;
          currentIndex = Index;
          setState(() {});
        },
        currentIndex: currentIndex,
        items: [
          BottomNavigationBarItem(
            icon: NavBarIcons(imageName: 'assets/svg/home.svg'),
            activeIcon: NavBarIcons(imageName: 'assets/svg/homeselect.svg'),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: NavBarIcons(imageName: 'assets/svg/location.svg'),
            activeIcon: NavBarIcons(imageName: 'assets/svg/locationselect.svg'),
            label: "Location",
          ),
          BottomNavigationBarItem(
            icon: NavBarIcons(imageName: 'assets/svg/love.svg'),
            activeIcon: NavBarIcons(imageName: 'assets/svg/loveselect.svg'),
            label: "Love",
          ),
          BottomNavigationBarItem(
            icon: NavBarIcons(imageName: 'assets/svg/profile.svg'),
            activeIcon: NavBarIcons(imageName: 'assets/svg/profileselect.svg'),
            label: "Profile",
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () =>
            Navigator.of(context).pushNamed(CreateEventScreen.routeName),
        child: Icon(Icons.add, size: 36),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }
}
