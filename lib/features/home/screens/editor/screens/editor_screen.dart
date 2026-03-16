import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:provider/provider.dart';
import 'package:vyoma/core/models/article_model.dart';
import 'package:vyoma/features/home/screens/editor/providers/article_content_provider.dart';
import 'package:vyoma/features/home/screens/editor/providers/html_to_delta_provider.dart';
import 'package:vyoma/features/home/screens/editor/widgets/article_category.dart';
import 'package:vyoma/features/home/screens/editor/widgets/author_details.dart';
import 'package:vyoma/features/home/screens/editor/widgets/datetime_selection.dart';
import 'package:vyoma/features/home/screens/editor/widgets/editor_action_buttons.dart';
import 'package:vyoma/features/home/screens/editor/widgets/editor_pop_avoid.dart';
import 'package:vyoma/features/home/screens/editor/widgets/editor_title.dart';
import 'package:vyoma/features/home/screens/editor/widgets/editor_toolbar.dart';
import 'package:vyoma/features/home/screens/editor/widgets/editor_view.dart';
import 'package:vyoma/features/home/screens/editor/widgets/event_location.dart';
import 'package:vyoma/features/home/screens/editor/widgets/exclusive_tile.dart';
import 'package:vyoma/features/home/screens/editor/widgets/thumbnail_image/thumbnail_image.dart';

class EditorScreen extends StatefulWidget {
  final ArticleModel? article;

  const EditorScreen({super.key, required this.article});

  @override
  State<EditorScreen> createState() => _EditorScreenState();
}

class _EditorScreenState extends State<EditorScreen> {
  late QuillController _quillController;
  bool _hasInitializedContent = false;

  @override
  void initState() {
    super.initState();

    // Initialize controller ONCE
    _quillController = QuillController.basic();

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      final article = widget.article ?? ArticleModel();
      context.read<ArticleContentProvider>().setArticle(article);
      context.read<HtmlToDeltaProvider>().startConversion(
        article.content ?? [],
      );
    });
  }

  void _updateControllerContent(List<dynamic> delta) {
    if (!_hasInitializedContent) {
      debugPrint("Updating controller with initial content");
      // Update the document without recreating controller
      _quillController.document = Document.fromJson(delta);
      _quillController.moveCursorToEnd();
      _hasInitializedContent = true;
      setState(() {}); // Force rebuild to show content
    }
  }

  @override
  void dispose() {
    _quillController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        await EditorPopAvoid.call(context);
      },
      child: Scaffold(
        bottomNavigationBar: EditorToolbar(quillController: _quillController),
        body: SafeArea(
          child: Stack(
            children: [
              SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Column(
                  children: [
                    const SizedBox(height: 70),
                    Consumer<ArticleContentProvider>(
                      builder: (context, provider, child) {
                        if (provider.isLoading) {
                          return Center(child: CircularProgressIndicator());
                        }

                        if (provider.hasError) {
                          return Center(child: Text(provider.error!));
                        }

                        if (provider.hasArticle) {
                          return Column(
                            key: ValueKey(provider.article?.id),
                            children: [
                              SizedBox(height: 15),
                              ArticleCategory(),
                              SizedBox(height: 15),
                              EditorTitle(),
                              SizedBox(height: 30),
                              AuthorDetails(),
                              SizedBox(height: 30),
                              ThumbnailImage(),
                              SizedBox(height: 30),

                              // Editor - NO Consumer here, just listen to changes
                              Consumer<HtmlToDeltaProvider>(
                                builder: (context, deltaProvider, child) {
                                  if (deltaProvider.isLoading) {
                                    return Center(
                                      child: CircularProgressIndicator(
                                        color: Colors.black,
                                      ),
                                    );
                                  }

                                  if (deltaProvider.hasError) {
                                    return Center(
                                      child: Text(deltaProvider.error!),
                                    );
                                  }

                                  // Update controller content ONCE when delta is ready
                                  if (deltaProvider.hasDelta &&
                                      !_hasInitializedContent) {
                                    WidgetsBinding.instance
                                        .addPostFrameCallback((_) {
                                          _updateControllerContent(
                                            deltaProvider.delta!,
                                          );
                                        });
                                  }

                                  // Always return the SAME controller
                                  return EditorView(
                                    quillController: _quillController,
                                  );
                                },
                              ),

                              SizedBox(height: 30),
                              DatetimeSelection(),
                              SizedBox(height: 30),
                              EventLocation(),
                              SizedBox(height: 30),
                              ExclusiveStoryTile(),
                              SizedBox(height: 100),
                            ],
                          );
                        }

                        return Center(child: CircularProgressIndicator());
                      },
                    ),
                  ],
                ),
              ),

              /// Action buttons
              /// Discard, Save, Publish
              EditorActionButtons(quillController: _quillController),
            ],
          ),
        ),
      ),
    );
  }
}
