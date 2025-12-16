import 'package:flutter/material.dart';

/// This is an [PreviewScreen] widget only
class PreviewScreenAuthorDetails extends StatelessWidget {
  final String authorName;
  final String authorProfileUrl;

  const PreviewScreenAuthorDetails({
    super.key,
    required this.authorName,
    required this.authorProfileUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      spacing: 8,
      children: [
        ColorFiltered(
          colorFilter: const ColorFilter.matrix(<double>[
            0.2126, 0.7152, 0.0722, 0, 0,
            0.2126, 0.7152, 0.0722, 0, 0,
            0.2126, 0.7152, 0.0722, 0, 0,
            0, 0, 0, 1, 0, //
          ]),
          child: CircleAvatar(
            foregroundImage: NetworkImage(authorProfileUrl),
            radius: 22,
          ),
        ),
        Text(authorName, style: Theme.of(context).textTheme.labelMedium),
      ],
    );
  }
}
