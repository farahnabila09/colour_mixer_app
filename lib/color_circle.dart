import 'package:flutter/material.dart';

class ColorCircle extends StatelessWidget {
  final int red;
  final int green;
  final int blue;

  const ColorCircle({
    required this.red,
    required this.green,
    required this.blue,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 200,
        height: 200,
        decoration: BoxDecoration(
          color: Color.fromRGBO(red, green, blue, 1),
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}