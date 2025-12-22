import 'package:flutter_quill/quill_delta.dart';
import 'package:flutter_quill_delta_from_html/flutter_quill_delta_from_html.dart';

List<Map<String, dynamic>> convertHtmlToDelta(List<String> content) {
  String htmlContent = "";

  if (content.isEmpty) {
    throw Exception("Article Content is empty");
  }

  // parse and add a new line after every statement
  for (String element in content) {
    htmlContent += "$element<br><br>";
  }

  // convert html to delta
  final Delta parsed = HtmlToDelta().convert(
    htmlContent,
    transformTableAsEmbed: false,
  );
  return parsed.toJson();
}
