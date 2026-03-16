import 'package:flutter/foundation.dart' as foundation;
import 'package:flutter/material.dart';
import 'package:vyoma/features/home/screens/editor/services/delta_to_html_converter.dart';

class DeltaToHtmlProvider extends ChangeNotifier {
  String? _html;
  String? _error;
  bool _isLoading = false;

  /// Getters
  String? get html => _html;

  String? get error => _error;

  bool get isLoading => _isLoading;

  bool get hasHtml => _html != null;

  bool get hasError => _error != null;

  /// Methods
  Future<void> startConversion(List<Map<String, dynamic>> deltaJson) async {
    _clearError();
    _setLoading(true);
    try {
      final convertedHtml = await convertDeltaToHtml(deltaJson);
      _html = convertedHtml;
    } catch (e) {
      _setError(e);
    } finally {
      _setLoading(false);
    }
  }

  /// Setters
  void _setLoading(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  void _clearError() {
    _error = null;
  }

  void _setError(dynamic e) {
    debugPrint(e.toString());
    _error = foundation.kDebugMode
        ? e.toString()
        : "Something went wrong, please try again!";
  }

  void reset() {
    _html = null;
    _error = null;
    _isLoading = false;
    notifyListeners();
  }
}
