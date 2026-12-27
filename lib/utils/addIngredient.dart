import 'package:flutter/material.dart';
import 'package:flutter_application_1/constants/visual.dart';

//
// Shows a Dialog for creating a new Ingredient
//
class InputIngredient extends StatelessWidget {
  
  final TextEditingController nameController;
  final TextEditingController caloriesController;
  final TextEditingController proteinController;
  final TextEditingController fatController;
  final TextEditingController carbsController; 
  final TextEditingController fiberController; 

  final VoidCallback onSave;
  final VoidCallback onCancel;

  InputIngredient({
    super.key, 
    required this.caloriesController, 
    required this.nameController, 
    required this.proteinController, 
    required this.fatController, 
    required this.carbsController,
    required this.fiberController,
    required this.onSave,
    required this.onCancel,});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: WINDOW,
      content: SizedBox(
        width: double.maxFinite,
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

                    Text("Ingredient", style: TextStyle(fontWeight: FontWeight.bold)),
                    //ingredient name
                    TextField(
                      decoration: InputDecoration(
                        border: OutlineInputBorder(), 
                        hintText: "Name",
                      ),
                      controller: nameController,
                    ),
                  
                    Text("Calories per 100g", style: TextStyle(fontWeight: FontWeight.bold)),
                    //ingredient calories
                    TextField(
                      keyboardType: TextInputType.numberWithOptions(decimal: true),
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: "Float | Empty for 0",
                      ),
                      controller: caloriesController,
                    ),
                  
                    Text("Protein per 100g", style: TextStyle(fontWeight: FontWeight.bold)),
                    //ingredient protein
                    TextField(
                      keyboardType: TextInputType.numberWithOptions(decimal: true),
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: "Float | Empty for 0",
                      ),
                      controller: proteinController,
                    ),
                  
                    Text("Fat per 100g", style: TextStyle(fontWeight: FontWeight.bold)),
                    //ingredient fat
                    TextField(
                      keyboardType: TextInputType.numberWithOptions(decimal: true),
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: "Float | Empty for 0",
                      ),
                      controller: fatController,
                    ),
                  
                    Text("Carbs per 100g", style: TextStyle(fontWeight: FontWeight.bold)),
                    //ingredient carbs
                    TextField(
                      keyboardType: TextInputType.numberWithOptions(decimal: true),
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: "Float | Empty for 0",
                      ),
                      controller: carbsController,
                    ),
                  
                  
                    Text("Fiber per 100g", style: TextStyle(fontWeight: FontWeight.bold)),
                    //ingredient carbs
                    TextField(
                      keyboardType: TextInputType.numberWithOptions(decimal: true),
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: "Float | Empty for 0",
                      ),
                      controller: fiberController,
                    ),
                  ],
                ),
              ),
      
        ),

        //Save and Cancel Buttons
        actions: [
            MaterialButton(
              color: BUTTON,
              onPressed: onSave,
              child: Text("Save"),
            ),

            MaterialButton(
              color: BUTTON,
              onPressed: onCancel,
              child: Text("Cancel"),
            ),
        ]
    );
  }
}