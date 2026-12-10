import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:recipe_application/Views/favorite_screen.dart';
import 'package:recipe_application/views/app_home_screen.dart';

class AppMainScreen extends StatefulWidget {
  const AppMainScreen({super.key});
  @override
  State<AppMainScreen> createState() => _AppMainScreenState();
}

class _AppMainScreenState extends State<AppMainScreen> {
  int selectedIndex = 0;
  late final List<Widget> page;
  @override
  void initState() {
    page = [
      const AppHomeScreen(),
      const FavoriteScreen(),
      navBarPage(Iconsax.heart),
      navBarPage(Iconsax.home),
  
    ];
     super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        selectedItemColor: Color(0xFF45809C),
        unselectedItemColor: Colors.grey,
        elevation: 0,
        type: BottomNavigationBarType.fixed,
        selectedLabelStyle: TextStyle(fontWeight: FontWeight.w600),
        unselectedLabelStyle: TextStyle(fontWeight: FontWeight.w500),
        currentIndex: selectedIndex,

        onTap: (value) {
          setState(() {
             selectedIndex = value;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(selectedIndex == 0 ? Iconsax.home5 : Iconsax.home1), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(selectedIndex == 1 ? Iconsax.heart5 : Iconsax.heart) , label: 'Favorites'),
        ],
      ),
      body: page[selectedIndex],
    );
  }
  Center navBarPage(iconName){
      return Center(
        child: Icon(iconName, size: 100),
      );
    }
}
