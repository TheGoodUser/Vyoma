import 'dart:math';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vyoma/core/constants/enums/card_face.dart';
import 'package:vyoma/features/home/screens/account/providers/id_card_transfer_provider.dart';
import 'package:vyoma/features/home/screens/account/widgets/id_card/id_card_back.dart';
import 'package:vyoma/features/home/screens/account/widgets/id_card/id_card_front.dart';
import 'package:vyoma/features/onboard/providers/acc_details_mgmt_provider.dart';

class IdCard extends StatefulWidget {
  final GlobalKey globalKey;

  const IdCard({super.key, required this.globalKey});

  @override
  State<IdCard> createState() => _IdCardState();
}

class _IdCardState extends State<IdCard> {
  double dragPosition = 0;
  bool stopAnimation = false;

  void animationPreview() async {
    for (var i = 0; i < 360; i++) {
      // Check if animation should stop before each step
      if (stopAnimation) return;

      await Future.delayed(const Duration(milliseconds: 1));

      // Check again after delay (and check if widget is still in tree)
      if (!mounted || stopAnimation) return;

      setState(() {
        dragPosition = i.toDouble();
        setImageSide();
      });
    }

    if (!stopAnimation) {
      setState(() {
        dragPosition = 0;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    animationPreview();
  }

  @override
  Widget build(BuildContext context) {
    final angle = dragPosition / 180 * pi;

    final transform = Matrix4.identity()
      ..setEntry(3, 2, 0.001)
      ..rotateY(angle);

    return GestureDetector(
      // Stop animation as soon as the user touches the card
      onHorizontalDragDown: (_) {
        setState(() {
          stopAnimation = true;
        });
      },
      onHorizontalDragUpdate: (details) {
        setState(() {
          stopAnimation = true;
          dragPosition -= details.delta.dx;
          dragPosition %= 360;

          setImageSide();
        });
      },
      child: Consumer<AccDetailsMgmtProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return CircularProgressIndicator();
          }

          if (provider.hasError) {
            return Text(provider.error);
          }

          return Transform(
            alignment: Alignment.center,
            transform: transform,
            child:
                context.watch<IdCardTransferProvider>().cardFace ==
                    CardFace.front
                ? RepaintBoundary(
                    key: widget.globalKey,
                    child: IdCardFront(details: provider.details),
                  )
                : Transform(
                    transform: Matrix4.identity()..rotateY(pi),
                    alignment: Alignment.center,
                    child: RepaintBoundary(
                      key: widget.globalKey,
                      child: IdCardBack(details: provider.details),
                    ),
                  ),
          );
        },
      ),
    );
  }

  void setImageSide() {
    if (dragPosition <= 90 || dragPosition >= 270) {
      context.read<IdCardTransferProvider>().setCardFace(CardFace.front);
    } else {
      context.read<IdCardTransferProvider>().setCardFace(CardFace.back);
    }
  }
}
