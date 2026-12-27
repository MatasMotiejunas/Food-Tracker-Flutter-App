import 'package:flutter/material.dart';
import 'package:flutter_application_1/constants/visual.dart';
import 'package:flutter_application_1/data/database.dart';
import 'package:flutter_application_1/utils/addToDay.dart';
import 'package:flutter_application_1/constants/constants.dart';
import 'package:flutter_application_1/utils/dayData.dart';
import 'package:flutter_application_1/utils/functions.dart';
import 'package:flutter_application_1/utils/showEaten.dart';
import 'package:flutter_application_1/utils/updateDailyGoals.dart';

//
// Shows todays details (eaten things, progress bar)
// Eaten Ingredients and Recipes can be added
//
class HomePage extends StatefulWidget {
  
  Database db;
  DateTime date;

  HomePage({super.key, required this.db, required this.date});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {


  late DayData today;

  TextEditingController caloriesGoalController = TextEditingController();
  TextEditingController proteinGoalController = TextEditingController();
  TextEditingController fatGoalController = TextEditingController();
  TextEditingController carbsGoalController = TextEditingController();
  TextEditingController fiberGoalController = TextEditingController();


  @override
  void initState() {
    DateTime dateYMD = DateTime(widget.date.year, widget.date.month, widget.date.day);

    List value = widget.db.days.putIfAbsent(dateYMD, () => []);
    today = DayData.createEaten(dateYMD, value);
    
    //widget.db.updateDayDatabase();
    super.initState();
  }

  void addIngredientsAndRecipes(List<int> chosenIngredients, List<TextEditingController> weightControllers, List<int> chosenRecipes, BuildContext dialogContext){
    //If no ingredients were chosen. Stays in the Dialog window
    if (chosenIngredients.isEmpty && chosenRecipes.isEmpty) return; 

    bool zeroWeight = false;

    setState((){
      List toAddIng = [];

      //ChosenIngredients contains indeces of ingredients
      for(int i in chosenIngredients){
        
        var ingredientWithWeight = [];
        for(var data in widget.db.ingredientList[i]){
          ingredientWithWeight.add(data);
        }

        String w = weightControllers[i].text;
        

        var weight = double.tryParse(w) ?? 0.0;
        if(weight == 0.0) {
          zeroWeight = true;
          return;
        }

        ingredientWithWeight.add(weight);
        toAddIng.add(ingredientWithWeight);
        
      }
      
      for(var ing in toAddIng){
        today.addIngredient(ing);
      }


      //Add Recipes
      for(int i in chosenRecipes){
        today.addRecipe(widget.db.recipeList[i]);
      }
      
    });

    if(zeroWeight) return;
    Navigator.of(dialogContext).pop();
    widget.db.days.update(today.date, (value) => today.eaten, ifAbsent: () => []);
    widget.db.updateDayDatabase();
  }


  void saveGoals(BuildContext dialogContext){
    setState(() {
      int calories = int.tryParse(caloriesGoalController.text)?? -1; 
      int protein = int.tryParse(proteinGoalController.text)?? -1;
      int fat = int.tryParse(fatGoalController.text)?? -1; 
      int carbs = int.tryParse(carbsGoalController.text)?? -1;
      int fiber = int.tryParse(fiberGoalController.text)?? -1;

      if(calories != -1){
        widget.db.caloriesGoal = calories;
      }
      if(protein != -1){
        widget.db.proteinGoal = protein;
      }
      if(fat != -1){
        widget.db.fatGoal = fat;
      }
      if(carbs != -1){
        widget.db.carbsGoal = carbs;
      }
      if(fiber != -1){
        widget.db.fiberGoal = fiber;
      }
      clearControllers();
    });
    Navigator.of(dialogContext).pop();
    widget.db.updateFoodDatabase();
  }


  void clearControllers(){
    caloriesGoalController.clear();
    proteinGoalController.clear();
    fatGoalController.clear();
    carbsGoalController.clear();
    fiberGoalController.clear();
  }



  void removeIngredient(String name, double weight){
    setState(() {
      List eaten = widget.db.days[today.date];

      for(int i=0; i<eaten.length; i++){
        if(eaten[i][0] == INGREDIENT && eaten[i][1][NAME] == name && eaten[i][1][WEIGHT] == weight){
          eaten.removeAt(i);
          break;
        } 
      }

      widget.db.updateDayDatabase();
      DateTime now = DateTime.now();
      DateTime nowNormal = DateTime(now.year, now.month, now.day);
      today = DayData.createEaten(nowNormal, widget.db.days[nowNormal]);
  
    });
    
  }


  void removeRecipe(String name){
    setState(() {
      List eaten = widget.db.days[today.date];

      for(int i=0; i<eaten.length; i++){
        if(eaten[i][0] == RECIPE && eaten[i][1][0] == name){
          eaten.removeAt(i);
          break;
        }
      }
    });

    widget.db.updateDayDatabase();
    DateTime now = DateTime.now();
    DateTime nowNormal = DateTime(now.year, now.month, now.day);
    today = DayData.createEaten(nowNormal, widget.db.days[nowNormal]);
  }


  void goBackTime(){
    Navigator.pushReplacement(
      context,
      MaterialPageRoute<void>(
        builder: (BuildContext context) => HomePage(db: widget.db, date: DateTime(today.date.year, today.date.month, today.date.day - 1)),
      ),
     );
  }

  void goForwardTime(){
    if(today.date.day + 1 > new DateTime.now().day) return;
    
    Navigator.pushReplacement(
      context,
      MaterialPageRoute<void>(
        builder: (BuildContext context) => HomePage(db: widget.db, date: DateTime(today.date.year, today.date.month, today.date.day + 1)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SCAFFOLD,
      appBar: AppBar(
        backgroundColor: BAR,
        title: Text("Home Page"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, 
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                MaterialButton(onPressed: goBackTime, 
                  child: Icon(Icons.arrow_back_ios_new_rounded)),
                Text("${today.date.year}-${today.date.month}-${today.date.day}"),
                MaterialButton(onPressed: goForwardTime,
                child: Icon(Icons.arrow_forward_ios_rounded))
            ]),

            SizedBox(height: 20),
          
            if(widget.db.caloriesGoal != 0) ...[
              Text("Calories ${today.calories} / ${widget.db.caloriesGoal}"),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 5.0, horizontal: 16.0),
                child: LinearProgressIndicator(value: today.calories/widget.db.caloriesGoal),
              ),
            ],

            
            if(widget.db.proteinGoal != 0) ...[
              Text("Protein ${today.protein} / ${widget.db.proteinGoal}"),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 5.0, horizontal: 16.0),
                child: LinearProgressIndicator(value: today.protein/widget.db.proteinGoal),
              ),  
            ],

            if(widget.db.fatGoal != 0) ...[         
              Text("Fat ${today.fat} / ${widget.db.fatGoal}"),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 5.0, horizontal: 16.0),
                child: LinearProgressIndicator(value: today.fat/widget.db.fatGoal),
              ),
            ],

            if(widget.db.carbsGoal != 0) ...[
              Text("Carbs ${today.carbs} / ${widget.db.carbsGoal}"),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 5.0, horizontal: 16.0),
                child: LinearProgressIndicator(value: today.carbs/widget.db.carbsGoal),
              ),
            ],
              
            if(widget.db.fiberGoal != 0) ...[
              Text("Fiber ${today.fiber} / ${widget.db.fiberGoal}"),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 5.0, horizontal: 16.0),
                child: LinearProgressIndicator(value: today.fiber/widget.db.fiberGoal),
              ),     
            ], 
            

            SizedBox(height: 10),

            MaterialButton(
              onPressed: () {showDialog(
                context: context,
                builder: (dialogContext){
                  return UpdateGoals(
                    caloriesGoalController: caloriesGoalController,
                    proteinGoalController: proteinGoalController,
                    fatGoalController: fatGoalController,
                    carbsGoalController: carbsGoalController,
                    fiberGoalController: fiberGoalController,
                    dialogContext: dialogContext,
                    onSave: saveGoals,
                    onCancel: (){
                        Navigator.of(dialogContext).pop();
                        clearControllers();
                    },
                  );
                }, );},
              
              color: BUTTON,
              child: Text("Change Goals"),),


              ShowEaten(list: today.eaten, removeIngredient: removeIngredient, removeRecipe: removeRecipe,),
              
          ],
        ),
      ),



      //Add eaten Ingredient
      floatingActionButton: FloatingActionButton(onPressed: (){
        showDialog(
          context: context,
          builder: (dialogContext) {
            return AddToDay(
              ingredients: widget.db.ingredientList, 
              recipes: widget.db.recipeList,
              weightControllers: generateControllers(widget.db.ingredientList.length),  
              onSave: addIngredientsAndRecipes,
              context: dialogContext,
              onCancel: (){
                Navigator.of(dialogContext).pop();
              });
          }
        );

        },
        backgroundColor: BUTTON,
        child: Icon(Icons.add)),
    );
  }
}