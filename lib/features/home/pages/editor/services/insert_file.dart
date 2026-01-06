import 'package:flutter/cupertino.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:vyoma/core/constants/enums/file_type.dart';
import 'package:vyoma/core/services/file_picker.dart';

/// The [insertFile] inserts only file type of [i]-[FileType.image],
/// [i]-[FileType.video] or [ni]-[FileType.audio]  to the [quillController]
Future<void> insertFile({
  required QuillController quillController,
  required FileType fileType,
}) async {
  final pickedFilePath = await _getFilePath(fileType);

  if (pickedFilePath.isNotEmpty) {
    // Selection(Pointer) position of the image being inserted
    final int insertOffset = quillController.selection.baseOffset;

    // Insert the file
    quillController.document.insert(
      insertOffset,
      _getObject(fileType, pickedFilePath),
    );

    // Update the selection(poi) to the end of the image
    quillController.updateSelection(
      TextSelection.collapsed(offset: insertOffset + 2),
      ChangeSource.local,
    );
  }
}

/// [_getFilePath] use the preferred function to pick the files
Future<String> _getFilePath(FileType fileType) {
  switch (fileType) {
    case FileType.image:
      return AppFilePicker.insertImage();
    case FileType.video:
      return AppFilePicker.insertVideo();
    case FileType.audio:
      return AppFilePicker.insertAudio();
    case FileType.iframe:
      return AppFilePicker.insertVideo();
    // return AppFilePicker.insertVideo();
  }
}

/// [_getObject] is an function defined for the dynamic Quill Object Embeds via
/// their [FileType] and the [pickedFilePath]
Object _getObject(FileType fileType, String pickedFilePath) {
  switch (fileType) {
    case FileType.image:
      return BlockEmbed.image(pickedFilePath);
    case FileType.video:
      return BlockEmbed.video(pickedFilePath);
    case FileType.audio:
      // Here the [AudioEmbed] is a custom extension of [BlockEmbed]
      // return AudioEmbed.audio(pickedFilePath);
      return BlockEmbed.video(pickedFilePath);
    case FileType.iframe:
      return BlockEmbed.video(pickedFilePath);
  }
}
