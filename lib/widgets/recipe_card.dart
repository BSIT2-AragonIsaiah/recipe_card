import 'package:flutter/material.dart';
import 'info_row.dart';
import 'ingredient_list.dart';
import '../constants/styles.dart';

class RecipeCard extends StatelessWidget{
  const RecipeCard({super.key});

  @override
  Widget build(BuildContext context){
    return Container(
      width: 300,
      child: Stack(
        children: [
          Card(  
            shape: RoundedRectangleBorder(
              borderRadius:BorderRadiusGeometry.circular(20),
            ),
            elevation:8,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [

                //image here
                ClipRRect(
                  borderRadius: BorderRadiusGeometry.vertical(
                    top: Radius.circular(20),
                  ),
                  child: Image.network(
                    'https://www.spendwithpennies.com/wp-content/uploads/2014/04/Lemon-Roast-Chicken-21.jpg',
                    height: 180,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),

                //content here
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      //Title here
                      Text(
                        "Lemon Herb Roasted Chicken",
                        style: titleStyle,
                      ),
                      
                      SizedBox(height: 10),

                      //Info Row
                      Row(
                        children: [
                          InfoRow(
                            icon: Icons.access_time, 
                            text: "Prep: 15 min"),

                          const SizedBox(width: 15),

                          InfoRow(
                            icon: Icons.restaurant, 
                            text: "Difficulty: Easy",
                          ),
                        ],
                      ),

                      SizedBox(height: 8),

                      InfoRow(
                        icon: Icons.star, 
                        text: "Cook: 45 min",
                      ),
                      
                      SizedBox(height: 12),

                      //Ingredients Title
                      Text(
                        "Ingredients:",
                          style: sectionTitle,
                      ),
                      
                      SizedBox(height: 6),

                      //Ingredients List
      
                      IngredientList(
                        ingredients: [
                          "1 whole chicken",
                          "lemons",
                          "lemons",
                          "Fresh rosemary",
                          "Resiple cormam",
                          "Pelite 1 ont Chicken",
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          //Heart Icon
          Positioned(
            bottom: 10,
            right: 10,
            child: CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(Icons.favorite_border),
            ), 
          ),
        ],
      )
    );
  }
}