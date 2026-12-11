import 'package:flutter/material.dart';

//
// Ingredient card design
// 
class Ingredient extends StatelessWidget {
  const Ingredient({super.key, required this.name, required this.caloriesPer100g, required this.proteinPer100g,
    required this.fatPer100g, required this.carbsPer100g, required this.fiberPer100g, required this.weight, required this.removeIngredient});


  final String name;
  final double caloriesPer100g;
  final double proteinPer100g;
  final double fatPer100g;
  final double carbsPer100g;
  final double fiberPer100g;
  final double weight;
  final Function(String, double) removeIngredient;
  


  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){showDialog(
        context: context, 
        builder: (dialogContext){
          return AlertDialog(
            backgroundColor: Colors.amberAccent,
            content: weight == 0 ? Text("$name \nCalories: $caloriesPer100g \nProtein: $proteinPer100g \nFat: $fatPer100g \nCarbs: $carbsPer100g \nFiber: $fiberPer100g") 
            : Text("$name \nCalories: $caloriesPer100g \nProtein: $proteinPer100g \nFat: $fatPer100g \nCarbs: $carbsPer100g \nFiber: $fiberPer100g \nWeight: $weight"),
          );
        });},
      child: Padding(
        padding: const EdgeInsets.all(25), //outter Padding
        child: Container(
          padding: const EdgeInsets.all(20), //inner Padding
          decoration: BoxDecoration(
            color: Colors.green,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children:[
              weight == 0 ? Text(name) : Text("$name  \n$weight"),
              
              GestureDetector(
                onTap: () => removeIngredient(name, weight),
                child: Container(
                  width: 25,
                  height: 25,
                  color:  Colors.red[300],
                  child: Center(child: Text("X")),
                ),
              ),
              ]),
        ),
      ),
    );
  }
}