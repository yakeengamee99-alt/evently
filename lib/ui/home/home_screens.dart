import 'package:evently/core/routes/app_routes.dart';
import 'package:evently/ui/home/tabs/home/favourite_tabs.dart';
import 'package:evently/ui/home/tabs/home/home_tabs.dart';
import 'package:evently/ui/home/tabs/home/profile_tabs.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:icon_plus/icon_plus.dart';

class HomeScreens extends StatefulWidget {
  const HomeScreens({super.key});

  @override
  State<HomeScreens> createState() => _HomeScreensState();
}

class _HomeScreensState extends State<HomeScreens> {
  List<Widget> tabs = [HomeTabs(), FavouriteTabs(), ProfileTabs()];
  int index = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: index == 2
          ? null
          : FloatingActionButton(
              onPressed: () {
                Navigator.pushNamed(context, AppRoutes.manageEvents);
              },
              child: Icon(Icons.add),
            ),
      body: tabs[index],
      bottomNavigationBar: ClipRRect(
        borderRadius: BorderRadius.circular(25),
        child: BottomNavigationBar(
          onTap: (newIndex) {
            setState(() {
              index = newIndex;
            });
          },
          items: [
            BottomNavigationBarItem(
              icon: Icon(Iconsax.home_1_outline),
              activeIcon: Icon(Iconsax.home_1_bold),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: Icon(Iconsax.search_favorite_outline),
              activeIcon: Icon(Iconsax.search_favorite_bold),
              label: "Favourite",
            ),
            BottomNavigationBarItem(
              icon: Icon(Iconsax.profile_add_outline),
              activeIcon: Icon(Iconsax.profile_add_bold),
              label: "Profile",
            ),
          ],
        ),
      ),
    );
  }
}
