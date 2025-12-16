import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class PublishButton extends StatelessWidget {
  const PublishButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: FloatingActionButton.extended(
        backgroundColor: Colors.blue.shade700,
        shape: RoundedRectangleBorder(
          side: BorderSide(color: Colors.black),
          borderRadius: BorderRadius.circular(14),
        ),
        icon: Icon(CupertinoIcons.paperplane, color: Colors.white, size: 28),
        label: Text(
          'Publish Now',
          style: Theme.of(
            context,
          ).textTheme.headlineSmall!.copyWith(color: Colors.white),
        ),
        onPressed: () {},
      ),
    );
  }
}
