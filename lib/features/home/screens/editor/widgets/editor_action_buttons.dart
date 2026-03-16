import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:vyoma/features/home/screens/editor/widgets/publish_button.dart';
import 'package:vyoma/features/home/screens/editor/widgets/save_to_draft_button.dart';

class EditorActionButtons extends StatelessWidget {
  final QuillController quillController;

  const EditorActionButtons({super.key, required this.quillController});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 8,
      left: 8,
      right: 8,
      child: Container(
        padding: EdgeInsets.fromLTRB(9, 8, 9, 8),
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Color.fromRGBO(0, 0, 0, 0.16),
              blurRadius: 6,
              spreadRadius: 0,
              offset: Offset(0, 3),
            ),
            BoxShadow(
              color: Color.fromRGBO(0, 0, 0, 0.23),
              blurRadius: 6,
              spreadRadius: 0,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            /// discard
            OutlinedButton.icon(
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(13),
                ),
              ),
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(
                Icons.clear_rounded,
                color: Colors.redAccent,
                size: 18,
              ),
              label: Text(
                'Discard',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: Colors.redAccent,
                  fontSize: 14.5,
                ),
              ),
            ),
            Spacer(),

            /// draft
            SaveToDraftButton(quillController: quillController),
            const SizedBox(width: 10),

            /// publish
            PublishButton(quillController: quillController),
          ],
        ),
      ),
    );
  }
}
