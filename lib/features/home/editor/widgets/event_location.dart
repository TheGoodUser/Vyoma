import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vyoma/core/constants/strings.dart';
import 'package:vyoma/features/home/editor/providers/article_content_provider.dart';
import 'package:vyoma/features/home/editor/widgets/box_title.dart';

class EventLocation extends StatefulWidget {
  const EventLocation({super.key});

  @override
  State<EventLocation> createState() => _EventLocationState();
}

class _EventLocationState extends State<EventLocation> {
  late TextEditingController _locationController;

  @override
  void initState() {
    super.initState();

    final location =
        context.read<ArticleContentProvider>().articleModel?.location ?? "";
    _locationController = TextEditingController(text: location);
  }

  @override
  void dispose() {
    _locationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        BoxTitle(title: AppStrings.locationTitle),
        TextField(
          decoration: InputDecoration(
            hintText: 'What is the location...?',
            hintStyle: Theme.of(
              context,
            ).textTheme.headlineSmall!.copyWith(color: Colors.grey.shade500),
          ),
          maxLines: null,
          controller: _locationController,
          onTapOutside: (event) {
            FocusManager.instance.primaryFocus?.unfocus();
          },
          onChanged: (value) {
            final provider = context.read<ArticleContentProvider>();
            final articleModel = provider.articleModel;
            if (articleModel != null) {
              articleModel.location = value;
              provider.updateArticleModel(articleModel);
            }
          },
          style: Theme.of(context).textTheme.headlineLarge,
          keyboardType: TextInputType.text,
        ),
      ],
    );
  }
}
