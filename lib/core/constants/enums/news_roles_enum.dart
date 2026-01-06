import 'package:vyoma/core/extensions/string_extension.dart';

enum NewsRole {
  // Executive / Management
  publisher,
  editorInChief,
  managingEditor,

  // Editorial Leadership
  sectionEditor,
  copyEditor,
  assignmentEditor,

  // Content Creation
  seniorJournalist,
  staffWriter,
  reporter,
  correspondent,

  // Multimedia & Technical
  photojournalist,
  videoProducer,
  graphicDesigner,

  // Entry Level / Support
  intern,
  contributor;

  /// Returns a user-friendly string for the UI
  String get displayName {
    switch (this) {
      case NewsRole.editorInChief: return 'Editor in Chief';
      case NewsRole.managingEditor: return 'Managing Editor';
      case NewsRole.sectionEditor: return 'Section Editor';
      case NewsRole.copyEditor: return 'Copy Editor';
      case NewsRole.assignmentEditor: return 'Assignment Editor';
      case NewsRole.seniorJournalist: return 'Senior Journalist';
      case NewsRole.staffWriter: return 'Staff Writer';
      case NewsRole.videoProducer: return 'Video Producer';
      case NewsRole.graphicDesigner: return 'Graphic Designer';
      default:
        return name.toTitle();
    }
  }
}