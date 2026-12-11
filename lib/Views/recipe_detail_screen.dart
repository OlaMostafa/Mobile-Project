import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:provider/provider.dart';
import 'package:recipe_application/Provider/favorite_provider.dart';
import 'package:recipe_application/Views/view_all_items.dart';

class RecipeDetailScreen extends StatefulWidget {
  final DocumentSnapshot<Object?> documentSnapshot;
  const RecipeDetailScreen({super.key, required this.documentSnapshot});

  @override
  State<RecipeDetailScreen> createState() => _RecipeDetailScreenState();
}

class _RecipeDetailScreenState extends State<RecipeDetailScreen> {
  @override
  Widget build(BuildContext context) {
    final Provider = FavoriteProvider.of(context);
    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: StartCookingAndFavoriteButton(Provider),
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                Hero(
                  tag: widget.documentSnapshot['image'] ,
                  child: Container(
                    height: MediaQuery.of(context).size.height/2.1,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        fit: BoxFit.cover,
                        image: NetworkImage(
                          widget.documentSnapshot['image'],
                        ),
                        ),
                    ),
                  ),
                ),

                // for back button
                Positioned(
                  top: 40, left: 10, right: 10,
                  child: Row(
                    children: [
                      MyIconButton(icon: Icons.arrow_back_ios_new,
                       pressed: (){
                        Navigator.pop(context);
                      } 
                      ),

                    ],
                  )
                  ),
                  
              ],
            )
          ],
        ),
      ),
    );
  }

  FloatingActionButton StartCookingAndFavoriteButton(FavoriteProvider Provider) {
    return FloatingActionButton.extended(
      backgroundColor: Colors.transparent,
      elevation: 0,
      onPressed: () {},
      label: Row(
        children: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xFF45809C),
              padding: EdgeInsets.symmetric(horizontal: 100, vertical: 10),
              foregroundColor: Colors.white,
            ),
            onPressed: () {},
            child: Text(
              "Start Cooking",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
          ),
          SizedBox(width: 10),
          IconButton(
            style: IconButton.styleFrom(
              shape: CircleBorder(
                side: BorderSide(
                color: Colors.grey.shade300,
                width: 2),
              ),
            ), 
            onPressed: () {
              Provider.toggleFavorite(widget.documentSnapshot);
            },
            icon: Icon(
              Provider.isExist(widget.documentSnapshot)
              ?Iconsax.heart5 
              :Iconsax.heart,
              color: Provider.isExist(widget.documentSnapshot)
              ? Colors.red 
              : Colors.black,
              size: 20,
              
              ),
          ),
        ],
      ),
    );
  }
}
