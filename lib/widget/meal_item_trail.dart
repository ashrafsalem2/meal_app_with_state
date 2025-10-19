import 'package:flutter/material.dart';

class MealItemTrail extends StatelessWidget {
  const MealItemTrail({super.key, required this.icon, required this.data});

  final IconData icon;
  final String data;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon),
        SizedBox(width: 6),
        Text(data, style: TextStyle(color: Colors.white)),
      ],
    );
  }
}
