import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:provider/provider.dart';
import 'package:vyoma/features/home/editor/providers/data_converter_provider.dart';
import 'package:vyoma/features/home/editor/screens/preview_screen.dart';

class PreviewButton extends StatelessWidget {
  final QuillController quillController;

  const PreviewButton({super.key, required this.quillController});

  /// This manages the state of content of the editor.
  /// It reads the delta json format, converts to html format then updates the article model.
  void _updateChangedContent(BuildContext context) {
    final dataConverterProvider = context.read<DataConverterProvider>();

    List<Map<String, dynamic>> content = quillController.document
        .toDelta()
        .toJson();
    dataConverterProvider.deltaToHtml(content);
  }

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton.extended(
      label: Text('Preview'),
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => PreviewScreen()),
        );
        _updateChangedContent(context);
      },
    );
  }
}
