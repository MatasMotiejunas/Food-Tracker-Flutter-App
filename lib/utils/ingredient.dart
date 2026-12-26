import 'package:flutter/material.dart';
import 'package:flutter_application_1/constants/visual.dart';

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
            backgroundColor: WINDOW,
            content: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(name, style: TextStyle(fontWeight: FontWeight.bold)),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: 
                    weight == 0 ? [Text("Calories: \nProtein: \nFat: \nCarbs: \nFiber:"), Text("$caloriesPer100g \n$proteinPer100g \n$fatPer100g \n$carbsPer100g \n$fiberPer100g") ]
                    : [Text("Calories: \nProtein: \nFat: \nCarbs: \nFiber: \nWeight:"), Text("$caloriesPer100g \n$proteinPer100g \n$fatPer100g \n$carbsPer100g \n$fiberPer100g \n$weight")],
                  
                )
              ],
            )
            
          );
        });},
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
            children:[
              weight == 0 ? Text(name, style: TextStyle(color: Colors.white)) : Text("$name  \n$weight g", style: TextStyle(color: Colors.white)),
              
              GestureDetector(
                onTap: () => removeIngredient(name, weight),
                child: Container(
                  width: 25,
                  height: 25,
                  color:  DELETE,
                  child: Center(child: Text("X")),
                ),
              ),
              ]),
        ),
      ),
    );
  }
}