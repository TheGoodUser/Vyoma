import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:provider/provider.dart';
import 'package:vyoma/core/constants/enums/file_type.dart';
import 'package:vyoma/features/home/screens/editor/providers/providers.dart';
import 'package:vyoma/features/home/screens/editor/services/insert_file.dart';

class EditorToolbar extends StatefulWidget {
  final QuillController quillController;

  const EditorToolbar({super.key, required this.quillController});

  @override
  State<EditorToolbar> createState() => _EditorToolbarState();
}

class _EditorToolbarState extends State<EditorToolbar> {
  @override
  Widget build(BuildContext context) {
    return Focus(
      canRequestFocus: false,
      child: Visibility(
        visible: context.watch<ToolbarFocusProvider>().isToolbarVisible,
        child: Padding(
          padding: MediaQuery.of(context).viewInsets,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Container(
              decoration: _boxDecoration(),
              child: QuillSimpleToolbar(
                controller: widget.quillController,
                config: QuillSimpleToolbarConfig(
                  dialogTheme: QuillDialogTheme(),
                  customButtons: [
                    QuillToolbarCustomButtonOptions(
                      tooltip: 'camera',
                      icon: Icon(Icons.camera_alt),
                      onPressed: () async => await insertFile(
                        quillController: widget.quillController,
                        fileType: FileType.image,
                      ),
                    ),
                    QuillToolbarCustomButtonOptions(
                      tooltip: 'video',
                      icon: Icon(Icons.movie_creation_outlined),
                      onPressed: () async => await insertFile(
                        quillController: widget.quillController,
                        fileType: FileType.video,
                      ),
                    ),

                    // // AUDIO
                    // QuillToolbarCustomButtonOptions(
                    //   tooltip: 'audio',
                    //   icon: Icon(Icons.audio_file),
                    //   onPressed: () async => await insertFile(
                    //     quillController: widget.quillController,
                    //     fileType: FileType.audio,
                    //   ),
                    // ),
                  ],
                  showHeaderStyle: false,
                  showCodeBlock: false,
                  showSubscript: false,
                  showSuperscript: false,
                  showLeftAlignment: false,
                  showRightAlignment: false,
                  showInlineCode: false,
                  showListBullets: false,
                  showListCheck: false,
                  showIndent: false,
                  showBackgroundColorButton: false,
                  showStrikeThrough: false,
                  showAlignmentButtons: true
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  BoxDecoration _boxDecoration() => BoxDecoration(
    color: Colors.white.withValues(alpha: 0.18),
    borderRadius: BorderRadius.all(Radius.circular(20)),
    border: Border.all(color: Colors.white.withValues(alpha: 0.3), width: 1),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withValues(alpha: 0.1),
        offset: Offset(0, 8),
        blurRadius: 32,
      ),
      BoxShadow(
        color: Colors.white.withValues(alpha: 0.5),
        offset: Offset(0, 1),
        blurRadius: 0,
        spreadRadius: 0,
      ),
      BoxShadow(
        color: Colors.white.withValues(alpha: 0.1),
        offset: Offset(0, -1),
        blurRadius: 0,
        spreadRadius: 0,
      ),
      BoxShadow(
        color: Colors.white.withValues(alpha: 0.2),
        offset: Offset(0, 0),
        blurRadius: 4,
        spreadRadius: 2,
      ),
    ],
  );
}
