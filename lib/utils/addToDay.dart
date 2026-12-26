import 'package:flutter/material.dart';
import 'package:flutter_application_1/constants/visual.dart';
import 'package:flutter_application_1/utils/IngList.dart';
import 'package:flutter_application_1/constants/constants.dart';
import 'package:flutter_application_1/utils/recipeList.dart';
import 'package:flutter_application_1/utils/searchBar.dart';
import 'package:flutter_application_1/utils/selectedButton.dart';

class AddToDay extends StatefulWidget {

  final List ingredients;
  final List recipes;
  final List<TextEditingController> weightControllers;
  final BuildContext context;
  List<int> isCheckedIng = [];
  List<int> isCheckedRec = [];
  List<int> showIngredientIndex = []; 
  List<int> showRecipeIndex = [];

  String selected = "Ingredients";

  final void Function(List<int>, List<TextEditingController>, List<int>, BuildContext) onSave;
  final VoidCallback onCancel;

  AddToDay({super.key, 
  required this.ingredients,
  required this.recipes,
  required this.weightControllers,
  required this.context,
  required this.onSave,
  required this.onCancel}){
    showIngredientIndex = List.generate(ingredients.length, (i) => i);
    showRecipeIndex = List.generate(recipes.length, (i) => i);
  }

  @override
  State<AddToDay> createState() => _AddToDayState();
}

class _AddToDayState extends State<AddToDay> {

  void checkName(String search){
    setState(() {
      if(widget.selected == "Ingredients"){
        if (search.isEmpty) {
          widget.showIngredientIndex = List.generate(widget.ingredients.length, (i) => i);
        }else{
          widget.showIngredientIndex = [
            for(int i=0; i<widget.ingredients.length; i++)
              if(widget.ingredients[i][NAME].toLowerCase().contains(search.toLowerCase()))
                i
          ]; 
        }
      }else{
        if(search.isEmpty){
          widget.showRecipeIndex = List.generate(widget.recipes.length, (i) => i);
        }else{
          widget.showRecipeIndex = [
            for(int i=0; i<widget.recipes.length; i++)
              if(widget.recipes[i][0].toLowerCase().contains(search.toLowerCase()))
                i
          ];
        }
      }
      
    });
  }


  void changeSelected(String select){
    setState(() {
      widget.selected = select;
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
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children:[
                SelectButton(text: "Ingredients", selectedText: widget.selected, changeSelected: changeSelected),
                SelectButton(text: "Recipes", selectedText: widget.selected, changeSelected: changeSelected),

              ]
            ),
           
            MySearchBar(check: checkName),

            widget.selected == "Ingredients" ? 
              IngredientList(showIngredientIndex: widget.showIngredientIndex,
                isChecked: widget.isCheckedIng, 
                ingredients: widget.ingredients, 
                weightControllers: widget.weightControllers) :
              RecipeList(showRecipeIndex: widget.showRecipeIndex,
                isChecked: widget.isCheckedRec,
                recipes: widget.recipes,),
            
            

            //Save and Cancel Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                MaterialButton(
                  color: BUTTON,
                  onPressed: () => widget.onSave(widget.isCheckedIng, widget.weightControllers, widget.isCheckedRec, widget.context),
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
        ),
      ),
    );
  }
}