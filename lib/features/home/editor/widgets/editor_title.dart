import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vyoma/core/constants/strings.dart';
import 'package:vyoma/features/home/editor/providers/article_content_provider.dart';
import 'package:vyoma/features/home/editor/widgets/box_title.dart';

class EditorTitle extends StatefulWidget {
  const EditorTitle({super.key});

  @override
  State<EditorTitle> createState() => _EditorTitleState();
}

class _EditorTitleState extends State<EditorTitle> {
  late TextEditingController _titleController;

  @override
  void initState() {
    super.initState();

    final title =
        context.read<ArticleContentProvider>().articleModel?.title ?? "";
    _titleController = TextEditingController(text: title);
  }

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        BoxTitle(title: AppStrings.titleTitle),
        TextField(
          decoration: InputDecoration(
            hintText: 'Write your headline...',
            hintStyle: Theme.of(
              context,
            ).textTheme.headlineSmall!.copyWith(color: Colors.grey.shade500),
          ),
          maxLines: null,
          controller: _titleController,
          onTapOutside: (event) {
            FocusManager.instance.primaryFocus?.unfocus();
          },
          onChanged: (value) {
            final provider = context.read<ArticleContentProvider>();
            final articleModel = provider.articleModel;
            if (articleModel != null) {
              articleModel.title = value;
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
