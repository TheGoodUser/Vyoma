import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:provider/provider.dart';
import 'package:vyoma/core/constants/strings.dart';
import 'package:vyoma/core/widgets/custom_snack_bar.dart';
import 'package:vyoma/features/home/editor/models/article.dart';
import 'package:vyoma/features/home/editor/providers/providers.dart';
import 'package:vyoma/features/home/editor/widgets/article_category.dart';
import 'package:vyoma/features/home/editor/widgets/author_details.dart';
import 'package:vyoma/features/home/editor/widgets/datetime_selection.dart';
import 'package:vyoma/features/home/editor/widgets/editor_title.dart';
import 'package:vyoma/features/home/editor/widgets/editor_toolbar.dart';
import 'package:vyoma/features/home/editor/widgets/editor_view.dart';
import 'package:vyoma/features/home/editor/widgets/event_location.dart';
import 'package:vyoma/features/home/editor/widgets/exclusive_tile.dart';
import 'package:vyoma/features/home/editor/widgets/preview_button.dart';
import 'package:vyoma/features/home/editor/widgets/thumbnail_image/thumbnail_image.dart';

class EditorScreen extends StatefulWidget {
  final Map<String, dynamic> articleObject;

  const EditorScreen({super.key, required this.articleObject});

  @override
  State<EditorScreen> createState() => _EditorScreenState();
}

class _EditorScreenState extends State<EditorScreen> {
  QuillController? _quillController;
  late ArticleModel _articleModel;

  @override
  void initState() {
    super.initState();

    // load the article
    _loadArticle(context);
    // convert the content to delta
    _quillHtmlManager(context);
  }

  /// [_loadArticle] manages the [ArticleModel] initialization
  void _loadArticle(BuildContext context) {
    _articleModel = ArticleModel.fromJson(widget.articleObject);
    // set state for article
    final ref = context.read<ArticleContentProvider>();
    ref.updateArticleModel(_articleModel);
  }

  /// [_quillHtmlManager] manages the [ArticleModel.content] conversion to [QuillController] initialization
  void _quillHtmlManager(BuildContext context) {
    final ref = context.read<DataConverterProvider>();
    if (_articleModel.id != null) {
      ref.htmlToDelta(_articleModel.content);
    }
    if (ref.deltaJson != null && ref.deltaJson!.isNotEmpty) {
      _quillController = QuillController(
        document: Document.fromJson(ref.deltaJson!),
        selection: TextSelection.collapsed(offset: 0),
      );
    } else {
      _quillController = QuillController.basic();
    }
  }

  @override
  void dispose() {
    _quillController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: EditorToolbar(quillController: _quillController!),
      floatingActionButton: PreviewButton(quillController: _quillController!),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Consumer<DataConverterProvider>(
            builder: (context, notifier, child) {
              if (notifier.isDeltaLoading) {
                return const Center(child: CircularProgressIndicator());
              }

              if (notifier.deltaErrorMessage != null) {
                // Show a snack bar with the error message
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  if (!mounted) return;
                  final scaffoldMessenger = ScaffoldMessenger.of(context);
                  scaffoldMessenger.showSnackBar(
                    CustomSnackBar.inform(
                      snackBarMessages: AppStrings.articleFailureLoading,
                    ),
                  );
                });
              }

              return Column(
                children: [
                  SizedBox(height: 15),

                  // category
                  ArticleCategory(),
                  SizedBox(height: 15),
                  // headline
                  EditorTitle(),
                  SizedBox(height: 30),
                  // author (byline)
                  AuthorDetails(),
                  SizedBox(height: 30),
                  // thumbnail
                  ThumbnailImage(),
                  SizedBox(height: 30),
                  // Editor
                  EditorView(quillController: _quillController!),
                  SizedBox(height: 30),

                  // Datetime selection
                  DatetimeSelection(),
                  SizedBox(height: 30),

                  // Location
                  EventLocation(),
                  SizedBox(height: 30),

                  // exclusive content
                  ExclusiveStoryTile(),
                  SizedBox(height: 100),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
