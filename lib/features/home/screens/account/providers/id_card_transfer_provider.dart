import 'package:flutter/foundation.dart' as foundation;
import 'package:flutter/material.dart';
import 'package:vyoma/core/constants/enums/card_face.dart';
import 'package:vyoma/features/home/screens/account/utils/widget_to_image.dart';

/// Provider to manage the ID Card share and download
class IdCardTransferProvider extends ChangeNotifier {
  bool _isLoading = false;
  String? _error;
  CardFace _cardFace = CardFace.front;

  bool get isLoading => _isLoading;

  CardFace get cardFace => _cardFace;

  String? get error => _error;

  bool get hasError => _error != null;

  void setCardFace(CardFace face) {
    _cardFace = face;
    notifyListeners();
  }

  /// methods
  Future<void> getCard({
    required BuildContext context,
    required CardFace face,
    required GlobalKey globalKey,
  }) async {
    _clearError();
    _setLoading(true);
    try {
      await WidgetToImage.capture(globalKey, face);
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
    debugPrint('ID_CARD_TRANSFER_PROVIDER: $e');
    _error = foundation.kDebugMode
        ? e.toString()
        : "Oops!, something went wrong.";
  }

  void reset() {
    _isLoading = false;
    _error = null;
    notifyListeners();
  }
}
