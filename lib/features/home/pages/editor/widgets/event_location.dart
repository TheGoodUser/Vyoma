import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vyoma/core/constants/strings.dart';
import 'package:vyoma/core/widgets/box_title.dart';
import 'package:vyoma/features/home/pages/editor/providers/article_content_provider.dart';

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
        context.read<ArticleContentProvider>().article?.location ?? "";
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
            final articleModel = provider.article;
            if (articleModel != null) {
              articleModel.location = value;
              provider.setArticle(articleModel);
            }
          },
          style: Theme.of(context).textTheme.headlineLarge,
          keyboardType: TextInputType.text,
        ),
      ],
    );
  }
}
