import 'package:flutter/material.dart';

class BottomNavItemWidget extends StatelessWidget {
  final String imagePath;
  final String title; // Add this field for the title
  final Function? onTap;
  final bool isSelected;
  const BottomNavItemWidget({super.key,  required this.imagePath,
    required this.title,  this.onTap, this.isSelected = false});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
      InkWell(
      onTap: onTap as void Function()?,
      child: Image.asset(
        imagePath,
        color: isSelected ? Color(0xff0f6b1f) : Color(0xff2e3240),
        height: 30,
        width: 30,
      ),
    ),
          SizedBox(height: 5,),
          Text(
            title,
            style: TextStyle(
                color: isSelected ? Color(0xff0f6b1f) : Color(0xff2e3240),
                fontSize: 11,
                fontWeight: FontWeight.w500
            ),
          ),
        ],
      ),
    );
  }
}