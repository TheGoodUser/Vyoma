import 'package:flutter/foundation.dart' as foundation;
import 'package:flutter/material.dart';
import 'package:vyoma/features/home/screens/editor/services/html_to_delta_converter.dart';

class HtmlToDeltaProvider extends ChangeNotifier {
  bool _isLoading = false;
  String? _error;
  List<Map<String, dynamic>>? _delta;

  /// Getters
  bool get hasDelta => _delta != null;

  bool get hasError => _error != null;

  bool get isLoading => _isLoading;

  String? get error => _error;

  List<Map<String, dynamic>>? get delta => _delta;

  /// Methods
  void startConversion(List<String> html) {
    _clearError();
    _setLoading(true);
    try {
      _delta = convertHtmlToDelta(html);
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
    _isLoading = false;
    _error = null;
    _delta = null;
    notifyListeners();
  }
}
