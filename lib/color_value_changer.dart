import 'package:flutter/material.dart';

class ColorValueChanger extends StatelessWidget {
  final String colorName;
  final double value;
  final Color activeColor;
  final Function(double) onChanged;

  const ColorValueChanger({
    required this.colorName,
    required this.value,
    required this.activeColor,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$colorName: ${value.toInt()}',
          style: TextStyle(fontSize: 18),
        ),
        Slider(
          value: value,
          min: 0,
          max: 255,
          activeColor: activeColor,
          onChanged: onChanged,
        ),
      ],
    );
  }
}