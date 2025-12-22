import 'package:flutter/material.dart';
import 'package:vyoma/features/home/editor/services/delta_to_html_converter.dart';
import 'package:vyoma/features/home/editor/services/html_to_delta_converter.dart';

class DataConverterProvider extends ChangeNotifier {
  /// Delta Json format
  List<Map<String, dynamic>>? _deltaJson;
  bool _isDeltaLoading = false;
  String? _deltaErrorMessage;

  /// Html format
  String? _html;
  bool _isHtmlLoading = false;
  String? _htmlErrorMessage;

  /// Delta Json format
  List<Map<String, dynamic>>? get deltaJson => _deltaJson;

  bool get isDeltaLoading => _isDeltaLoading;

  String? get deltaErrorMessage => _deltaErrorMessage;

  /// Html format
  String? get html => _html;

  bool get isHtmlLoading => _isHtmlLoading;

  String? get htmlErrorMessage => _htmlErrorMessage;

  /// [htmlToDelta] takes [htmlContent] in html format and converts into delta format.
  void htmlToDelta(List<String>? htmlContent) {
    try {
      _isDeltaLoading = true;
      notifyListeners();

      // The article is being edited but with empty content.
      if (htmlContent == null) {
        _deltaJson = null;
        _isDeltaLoading = false;
        _deltaErrorMessage = "Empty article content";
        notifyListeners();
        return;
      }

      _deltaJson = convertHtmlToDelta(htmlContent);

      _isDeltaLoading = false;
      notifyListeners();
    } catch (e) {
      _isDeltaLoading = false;
      _deltaErrorMessage = e.toString();
      notifyListeners();
    }
  }

  /// [deltaToHtml] takes [deltaContent] in [List<Map<String, dynamic>>] format and converts it to [Html] format.

  Future<void> deltaToHtml(List<Map<String, dynamic>> deltaContent) async {
    try {
      _isHtmlLoading = true;
      notifyListeners();

      _html = await convertDeltaToHtml(deltaContent);
      _isHtmlLoading = false;
      notifyListeners();
    } catch (e) {
      debugPrint("CAUGHT CAUGHT: $e");
      _isHtmlLoading = false;
      _htmlErrorMessage = e.toString();
      notifyListeners();
    }
  }
}
