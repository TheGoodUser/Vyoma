import 'dart:math';

import 'package:flutter/material.dart';

class CircularWidgetArrangement extends StatelessWidget {
  final List<Widget> children;
  final double radius;
  final double centerSize;

  const CircularWidgetArrangement({
    super.key,
    required this.children,
    this.radius = 150,
    this.centerSize = 80,
  });

  @override
  Widget build(BuildContext context) {
    final double totalSize = radius * 2 + centerSize;

    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        // border: Border.all(color: Colors.black),
      ),
      width: totalSize,
      height: totalSize,
      child: Stack(
        children: [
          // center decorations
          ...[

            Center(
              child: Container(
                width: centerSize + 290,
                height: centerSize + 290,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.grey.shade300, width: 2),
                ),
              ),
            ),
            Center(
              child: Container(
                width: centerSize + 280,
                height: centerSize + 280,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.grey.shade300, width: 2),
                ),
              ),
            ),


            Center(
              child: Container(
                width: centerSize + 190,
                height: centerSize + 190,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.grey.shade300, width: 2),
                ),
              ),
            ),
            Center(
              child: Container(
                width: centerSize + 180,
                height: centerSize + 180,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.grey.shade300, width: 2),
                ),
              ),
            ),

            Center(
              child: Container(
                width: centerSize + 110,
                height: centerSize + 110,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.grey.shade300, width: 2),
                ),
              ),
            ),
            Center(
              child: Container(
                width: centerSize + 100,
                height: centerSize + 100,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.grey.shade300, width: 2),
                ),
              ),
            ),

            // blue ringed circle
            Center(
              child: Container(
                width: centerSize + 20,
                height: centerSize + 20,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.blue.shade300, width: 2),
                ),
              ),
            ),

            // thin smallest circle
            Center(
              child: Container(
                width: centerSize + 10,
                height: centerSize + 10,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.grey.shade300, width: 2),
                ),
              ),
            ),

            // thick smallest circle
            Center(
              child: Container(
                width: centerSize - 15,
                height: centerSize - 15,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.grey.shade300, width: 7),
                ),
                child: Icon(Icons.hourglass_bottom, color: Colors.black,),
              ),
            ),
          ],

          ...List.generate(children.length, (index) {
            final angle = (2 * pi * index) / children.length - pi / 2;

            return LayoutBuilder(
              builder: (context, constraints) {
                return Center(
                  child: Transform(
                    transform: Matrix4.identity()
                      ..translate(radius * cos(angle), radius * sin(angle))
                      ..rotateZ(angle + pi / 2),
                    alignment: Alignment.center,
                    child: children[index],
                  ),
                );
              },
            );
          }),
        ],
      ),
    );
  }
}
