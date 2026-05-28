import 'package:flutter/material.dart';
import 'color_circle.dart';
import 'color_value_changer.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ColorMixer(),
    );
  }
}

class ColorMixer extends StatefulWidget {
  @override
  _ColorMixerState createState() => _ColorMixerState();
}

class _ColorMixerState extends State<ColorMixer> {
  double red = 0;
  double green = 0;
  double blue = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("RGB Color Mixer"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            ColorCircle(
              red: red.toInt(),
              green: green.toInt(),
              blue: blue.toInt(),
            ),

            SizedBox(height: 30),

            ColorValueChanger(
              colorName: "Red",
              value: red,
              activeColor: Colors.red,
              onChanged: (value) {
                setState(() {
                  red = value;
                });
              },
            ),

            ColorValueChanger(
              colorName: "Green",
              value: green,
              activeColor: Colors.green,
              onChanged: (value) {
                setState(() {
                  green = value;
                });
              },
            ),

            ColorValueChanger(
              colorName: "Blue",
              value: blue,
              activeColor: Colors.blue,
              onChanged: (value) {
                setState(() {
                  blue = value;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}