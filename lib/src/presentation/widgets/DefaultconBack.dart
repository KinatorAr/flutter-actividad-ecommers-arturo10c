import 'package:flutter/material.dart';

class Defaultconback extends StatelessWidget {
  final double left;
  final double top;

  Defaultconback({
    required this.left,
    required this.top,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.topLeft,
      margin: EdgeInsets.only(left: left, top: top),
      child: IconButton(
        onPressed: () {
          Navigator.pop(context);  // Navega hacia atrás
        },
        icon: Icon(
          Icons.arrow_back_ios,
          size: 40,
          color: Colors.white,
        ),
      ),
    );
  }
}
