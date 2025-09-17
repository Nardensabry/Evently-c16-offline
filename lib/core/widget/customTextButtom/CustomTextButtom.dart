import 'package:evently/core/resource/colorsManager/colorsManager.dart';
import 'package:flutter/material.dart';

class CustomTextButtom extends StatelessWidget {
  const CustomTextButtom({super.key , required this.text,required this.onTap,this.textAlign =TextAlign.center});
final String text;
final VoidCallback onTap;
final TextAlign textAlign;
  @override
  Widget build(BuildContext context) {

    return   GestureDetector(
      onTap: onTap,
      child: Text(text,
        textAlign: textAlign,
        style: TextStyle(

          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: ColorsManager.Blue,
          decoration: TextDecoration.underline,
          decorationColor: ColorsManager.Blue


      ),
      ),
    );

  }
}
