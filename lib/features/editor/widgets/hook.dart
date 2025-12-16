import 'package:flutter/material.dart';

class Hook extends StatelessWidget {
  final double height;

  const Hook({super.key, required this.height});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          margin: EdgeInsets.fromLTRB(0, 6, 5, 3),
          height: height,
          width: 15,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(5),
              bottomLeft: Radius.circular(5),
            ),
            border: Border(
              left: BorderSide(color: Colors.brown),
              top: BorderSide(color: Colors.brown),
              bottom: BorderSide(color: Colors.brown),
            ),
          ),
        ),
        Positioned(
          bottom: 0,
          right: 1,
          child: Container(
            height: 7,
            width: 7,
            decoration: BoxDecoration(
              color: Colors.brown,
              shape: BoxShape.circle,
            ),
          ),
        ),
      ],
    );
  }
}
