import "package:flutter/material.dart";
import "package:flutter_application_1/constants/constants.dart";
import "package:flutter_application_1/constants/visual.dart";

//
// Recipe card Design
//
class Recipe extends StatelessWidget {
  final List ingredients;
  final String name;
  final Function(String) removeRecipe;

  double calories = 0.0;
  double protein = 0.0;
  double fat = 0.0;
  double carbs = 0.0;
  double fiber = 0.0;

  Recipe({super.key, required this.name, required this.ingredients, required this.removeRecipe}){
    //Calculate the details of the Recipe by going through the ingredients
    for(var ing in ingredients){
      calories += ing[CALORIES] * ing[WEIGHT] / 100;
      protein += ing[PROTEIN] * ing[WEIGHT] / 100;
      fat += ing[FAT] * ing[WEIGHT] / 100;
      carbs += ing[CARBS] * ing[WEIGHT] / 100;
      fiber += ing[FIBER] * ing[WEIGHT] / 100;
    }

    calories = double.parse(calories.toStringAsFixed(1));
    protein = double.parse(protein.toStringAsFixed(1));
    fat = double.parse(fat.toStringAsFixed(1));
    carbs = double.parse(carbs.toStringAsFixed(1));
    fiber = double.parse(fiber.toStringAsFixed(1));
  }


  //Build a list with only the names, calories and weight of the Ingredients
  //Firs element is the name and calories of the Recipe
  List<Text> ingredientNames(){
    List<Text> names = [Text(name, style: TextStyle(color: Colors.white,))];
    for(var ing in ingredients) {
      var nm = ing[NAME];
      var cal = ing[CALORIES] * ing[WEIGHT] / 100;
      cal = double.parse(cal.toStringAsFixed(1));
      var weight = ing[WEIGHT];
      names.add(Text("$nm  $weight g", style: TextStyle(color: Colors.white,)));
    }
    return names;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){showDialog(
        context: context, 
        builder: (dialogContext){
          return AlertDialog(
            backgroundColor: WINDOW,
            content: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(name, style: TextStyle(fontWeight: FontWeight.bold)),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: 
                    [
                      Text("Calories: \nProtein: \nFat: \nCarbs: \nFiber:"), Text("$calories \n$protein \n$fat \n$carbs \n$fiber") 
                    ]
                  
                )
              ],
            )
            
          );
        });
         
      },
      child: Padding(
        padding: const EdgeInsets.all(25), //outter Padding
        child: Container(
          padding: const EdgeInsets.all(20), //inner Padding
          decoration: BoxDecoration(
            color: ELEMENT,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                children: ingredientNames(),
              ),
      
              GestureDetector(
                onTap: () => removeRecipe(name),
                child: Container(
                  width: 25,
                  height: 25,
                  color:  DELETE,
                  child: Center(child: Text("X")),
                ),
              ),
            ]
          )
        ),
      ),
    );
  }
}