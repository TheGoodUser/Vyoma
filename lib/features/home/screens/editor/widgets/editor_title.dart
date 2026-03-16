import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vyoma/core/constants/strings.dart';
import 'package:vyoma/core/widgets/box_title.dart';
import 'package:vyoma/features/home/screens/editor/providers/article_content_provider.dart';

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

    final title = context.read<ArticleContentProvider>().article?.title ?? "";
    _titleController = TextEditingController(text: title);
  }

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.read<ArticleContentProvider>();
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
            if (value.isNotEmpty) {
              provider.article!.title = value;
              provider.notify();
            }
          },
          style: Theme.of(context).textTheme.headlineLarge,
          keyboardType: TextInputType.text,
        ),
      ],
    );
  }
}
