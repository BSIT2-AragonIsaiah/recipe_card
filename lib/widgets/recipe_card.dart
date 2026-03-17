import 'package:flutter/material.dart';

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
              mainAxisAlignment: MainAxisSize.min,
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
                        style: TextStyle(
                          fontSize: 18
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 10),

                      //Info Row
                      Row(
                        children: [
                          Icon(Icons.access_time, size: 18),
                          SizedBox(width: 5),
                          Text("Prep: 15 mins"),

                          SizedBox(width: 15),

                          Icon(Icons.restaurant, size: 18),
                          SizedBox(width: 5),
                          Text("Easy"),
                        ],
                      ),

                      SizedBox(height: 8),

                      Row(
                        children: [
                          Icon(Icons.star, size: 18),
                          SizedBox(width: 5),
                          Text("Cook: 45 mins"),
                        ],
                      ),  

                      SizedBox(height: 12),

                      //Ingredients Title
                      Text(
                        "Ingredients:",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 6),

                      //Ingredients List
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("• 1 Whole chicken "),
                          Text("• Lemons "),
                          Text("• Fresh rosemary "),
                          Text("• Garlic "),
                          Text("• Olive Oil"),
                        ]
                      ),
                    ],
                  )
                )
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