import 'package:flutter/material.dart';

class MealsMetaData extends StatelessWidget {
  const MealsMetaData({
    super.key,
    required this.icon,
    required this.lable,
  });

  final IconData icon;
  final String lable;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: Colors.white),
        SizedBox(width: 6),
        Text(
          lable,
          style: TextStyle(
            fontSize: 17,
            color: Colors.white,
          ),
        ),
      ],
    );
  }
}
