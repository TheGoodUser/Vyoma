import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:flutter_quill_extensions/flutter_quill_extensions.dart';
import 'package:provider/provider.dart';
import 'package:vyoma/core/constants/strings.dart';
import 'package:vyoma/core/services/network_url_validator.dart';
import 'package:vyoma/core/widgets/box_title.dart';
import 'package:vyoma/core/widgets/custom_snack_bar.dart';
import 'package:vyoma/features/home/screens/editor/providers/providers.dart';
import 'package:vyoma/features/home/screens/editor/widgets/video_player/video_player.dart';

class EditorView extends StatefulWidget {
  final QuillController quillController;

  const EditorView({super.key, required this.quillController});

  @override
  State<EditorView> createState() => _EditorViewState();
}

class _EditorViewState extends State<EditorView> {
  late FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    _focusNode.addListener(_onFocusChange);

    // Save the contents in DataConverterProvider
    // _initState(context);
  }

  void _onFocusChange() {
    final toolbarFocusProvider = context.read<ToolbarFocusProvider>();
    if (_focusNode.hasFocus) {
      toolbarFocusProvider.updateToolbarVisibility(true);
    } else {
      toolbarFocusProvider.updateToolbarVisibility(false);
    }
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 10,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        BoxTitle(title: AppStrings.bodyTitle),

        SizedBox(
          height: MediaQuery.sizeOf(context).height * 0.70,
          width: double.maxFinite,
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(
                color: Theme.of(context).highlightColor,
                width: 1.5,
              ),
            ),
            child: QuillEditor.basic(
              focusNode: _focusNode,
              controller: widget.quillController,
              config: QuillEditorConfig(
                padding: EdgeInsetsGeometry.symmetric(
                  horizontal: 10,
                  vertical: 15,
                ),
                embedBuilders: [
                  ...FlutterQuillEmbeds.editorBuilders(
                    imageEmbedConfig: QuillEditorImageEmbedConfig(
                      imageProviderBuilder: (context, imageUrl) {
                        if (isNetworkUrl(imageUrl)) {
                          return NetworkImage(imageUrl);
                        }
                        return FileImage(File(imageUrl));
                      },
                    ),

                    videoEmbedConfig: QuillEditorVideoEmbedConfig(
                      customVideoBuilder: (videoUrl, readOnly) {
                        if (videoUrl.isNotEmpty) {
                          return VideoPlayerWidget(src: videoUrl);
                        } else {
                          final scaffoldMessenger = ScaffoldMessenger.of(
                            context,
                          );
                          scaffoldMessenger.showSnackBar(
                            CustomSnackBar.inform(
                              snackBarMessages: AppStrings.fileSizeTooBig,
                            ),
                          );
                          return null;
                        }
                      },
                    ),
                  ),

                  // Custom Audio Embed Builder
                  // const AudioEmbedBuilder(),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
