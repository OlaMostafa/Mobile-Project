import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:recipe_application/Widget/banner.dart';

class AppHomeScreen extends StatefulWidget {
  const AppHomeScreen({super.key});

  @override
  State<AppHomeScreen> createState() => _AppHomeScreenState();
}

class _AppHomeScreenState extends State<AppHomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFEBEFF5),
      body: SafeArea( 
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              headerPart(),
              searchBar(),
              BannerToExplore(),

               Padding(
                 padding: const EdgeInsets.symmetric(vertical: 20),
                 child: Text(
                  "Categories",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold
                  ),
                  ),
               )
            ],
          ),
        )
       
      ),
    );
  }

  Padding searchBar() {
    return Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: TextField(
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  prefixIcon: Icon(Iconsax.search_normal, color: Colors.grey),
                  border: InputBorder.none,
                  hintText: 'Search for recipes',
                  hintStyle: TextStyle(color: Colors.grey),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                    
                ),
              ),
            );
  }

  Widget headerPart() {
    return Text(
      'What are you \ncooking today?',
      style: TextStyle(
        fontSize: 28,
          fontWeight: FontWeight.bold,
          height: 1,
          letterSpacing: 1.2,
        ),
    );
  }
}
