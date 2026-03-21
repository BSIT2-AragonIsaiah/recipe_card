import 'package:flutter/material.dart';
import '../widgets/recipe_card.dart';

class RecipeScreen extends StatelessWidget{
  const RecipeScreen({super.key});

  @override
  Widget build(BuildContext context){
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: RecipeCard(),
      ),
    );
  }
}