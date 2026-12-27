import 'package:flutter/material.dart';
import 'package:flutter_application_1/constants/visual.dart';

class UpdateGoals extends StatelessWidget {

  final TextEditingController caloriesGoalController;
  final TextEditingController proteinGoalController;
  final TextEditingController fatGoalController;
  final TextEditingController carbsGoalController;
  final TextEditingController fiberGoalController; 
  final BuildContext dialogContext;

  final void Function(BuildContext) onSave;
  final VoidCallback onCancel;

  const UpdateGoals({super.key,
  required this.caloriesGoalController, 
  required this.proteinGoalController,
  required this.fatGoalController, 
  required this.carbsGoalController,
  required this.fiberGoalController, 
  required this.dialogContext,
  required this.onSave,
  required this.onCancel});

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
              Text("Calories", style: TextStyle(fontWeight: FontWeight.bold)),
              //ingredient calories
              TextField(
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "Integer | Empty",
                ),
                controller: caloriesGoalController,
                
              ),

              Text("Protein", style: TextStyle(fontWeight: FontWeight.bold)),
              //ingredient protein
              TextField(
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "Integer | Empty",
                ),
                controller: proteinGoalController,
              ),

              Text("Fat", style: TextStyle(fontWeight: FontWeight.bold)),
              //ingredient fat
              TextField(
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "Integer | Empty",
                ),
                controller: fatGoalController,
              ),

              Text("Carbs", style: TextStyle(fontWeight: FontWeight.bold)),
              //ingredient carbs
              TextField(
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "Integer | Empty",
                ),
                controller: carbsGoalController,
              ),


              Text("Fiber", style: TextStyle(fontWeight: FontWeight.bold)),
              //ingredient carbs
              TextField(
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "Integer | Empty",
                ),
                controller: fiberGoalController,
              ),
                    
            ],
          ),
        ),
      
      ),

        //Save and Cancel Buttons
      actions: [
            MaterialButton(
              color: BUTTON,
              onPressed: (){onSave(dialogContext);},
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







