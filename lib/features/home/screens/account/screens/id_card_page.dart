import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vyoma/core/constants/enums/card_face.dart';
import 'package:vyoma/features/home/screens/account/providers/id_card_transfer_provider.dart';
import 'package:vyoma/features/home/screens/account/widgets/id_card/id_card.dart';
import 'package:vyoma/features/home/screens/account/widgets/id_card_transfer_dialog.dart';

class IdCardPage extends StatefulWidget {
  const IdCardPage({super.key});

  @override
  State<IdCardPage> createState() => _IdCardPageState();
}

class _IdCardPageState extends State<IdCardPage> {
  final GlobalKey _globalKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IdCard(globalKey: _globalKey),
          const SizedBox(height: 20),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
            ),
            onPressed: _getCard,
            label: Text(
              context.watch<IdCardTransferProvider>().cardFace ==
                  CardFace.front
                  ? 'ID Front'
                  : 'ID Back',
            ),
            icon: Icon(Icons.save_alt),
            iconAlignment: IconAlignment.end,
          ),
        ],
      ),
    );
  }

  void _getCard() async {
    // loading screen
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) => IdCardTransferDialog(),
    );

    await context.read<IdCardTransferProvider>().getCard(
      context: context,
      face: CardFace.front,
      globalKey: _globalKey,
    );

    // sleeps for 1.5 seconds
    await Future.delayed(Duration(milliseconds: 1500));

    if (mounted) {
      Navigator.of(context, rootNavigator: true).pop();
    }
  }
}
