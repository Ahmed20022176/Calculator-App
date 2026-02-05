import 'package:calculator_app/constant.dart';
import 'package:flutter/material.dart';

class MyButton extends StatelessWidget {
  final String title;
  final Color color;
  final VoidCallback onpress;

  const MyButton({super.key,required this.title, this.color =const Color(0xffa5a5a5),required this.onpress});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: InkWell(
          onTap: onpress,
          child: Container(
            height: 80,
            decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle

            ),

            child: Center(
              child: Text(title,style: TextStyle(fontSize:28,color: whiteColor)),
            ),
          ),
        ),
      ),
    );
  }
}