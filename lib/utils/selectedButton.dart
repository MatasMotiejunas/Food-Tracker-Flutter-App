import 'package:flutter/material.dart';
import 'package:flutter_application_1/constants/visual.dart';

//
// Button for choosing something
// If it is the selected Button, it appears darker
//
class SelectButton extends StatelessWidget {

  final String text;
  final String selectedText;
  final ValueChanged<String> changeSelected;

  const SelectButton({
    super.key,
    required this.text,
    required this.selectedText,
    required this.changeSelected});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => changeSelected(text),
      child: Container(
        padding: EdgeInsets.all(5),
        decoration: BoxDecoration(
          color: text == selectedText ? SELECTED : BUTTON,
          border: Border.all(width: 2, color: SELECTED),
          borderRadius: BorderRadius.circular(5),
        ),
        child: Text(text),
      ),
    );
  }
}