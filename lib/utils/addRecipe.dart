import 'package:flutter/material.dart';
import 'package:flutter_application_1/constants/visual.dart';
import 'package:flutter_application_1/utils/IngList.dart';
import 'package:flutter_application_1/constants/constants.dart';
import 'package:flutter_application_1/utils/searchBar.dart';


//
// Dialog for creating a Recipe
//
class InputRecipe extends StatefulWidget {

  final List ingredients;
  final TextEditingController nameController;
  final List<TextEditingController> weightControllers;
  final BuildContext context;
  List<int> isChecked;
  //List of indexes of those ingredients, that have to be shown under the SearchBar
  List<int> showIngredientIndex = []; 

  final void Function(List<int>, List<TextEditingController>, BuildContext) onSave;
  final VoidCallback onCancel;


  InputRecipe({super.key, 
  required this.ingredients, 
  required this.nameController, 
  required this.weightControllers,
  required this.context,
  required this.isChecked, 
  required this.onSave, 
  required this.onCancel}){
        showIngredientIndex = List.generate(ingredients.length, (i) => i);
  }

  @override
  State<InputRecipe> createState() => _InputRecipeState();
}

class _InputRecipeState extends State<InputRecipe> {

  //Updates the shown list when interacting with the SearchBar
  void checkName(String search){
    setState(() {
      if (search.isEmpty) {
        //show all
        widget.showIngredientIndex = List.generate(widget.ingredients.length, (i) => i);
      }else{
        //show the ones that contain the input string 'search'
        widget.showIngredientIndex = [
          for(int i=0; i<widget.ingredients.length; i++)
            if(widget.ingredients[i][NAME].toLowerCase().contains(search.toLowerCase()))
              i
        ];
        
      }
      
    });
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: WINDOW,
      content: Container(
        height: 400,
        width: 250,
        color: WINDOW,
        child: Column(
          children: [
            MySearchBar(check: checkName),

            //Creates the List with Checkbox, Ingredient and Weight Input
            IngredientList(showIngredientIndex: widget.showIngredientIndex,
              isChecked: widget.isChecked, 
              ingredients: widget.ingredients, 
              weightControllers: widget.weightControllers),
           
            TextField(
              decoration: InputDecoration(
                border: OutlineInputBorder(), 
                hintText: "Name",
              ),
              controller: widget.nameController,
            ),

            SizedBox(height: 10),


            //Save and Cancel Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                MaterialButton(
                  color: BUTTON,
                  onPressed: () => widget.onSave(widget.isChecked, widget.weightControllers, widget.context),
                  child: Text("Save"),
                ),
                
                const SizedBox(width: 5),

                MaterialButton(
                  color: BUTTON,
                  onPressed: widget.onCancel,
                  child: Text("Cancel"),
                ),
              ],
            ),
          ],
        )
      ),
    );
  }
}