import 'package:flutter/foundation.dart' as foundation;
import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import 'package:vyoma/core/models/account_details_model.dart';
import 'package:vyoma/core/services/account_details_service.dart';

class AccDetailsMgmtProvider extends ChangeNotifier {
  AccountDetailsModel _details = AccountDetailsModel();

  String? _error;

  bool _isLoading = false;

  /// (Getters)
  AccountDetailsModel get details => _details;

  bool get hasError => _error != null;

  String get error => _error!;

  bool get isLoading => _isLoading;

  bool get hasData => _details.id != null;

  bool get hasWebUrl =>
      _details.channelUrl != null && _details.channelUrl!.isNotEmpty;

  /// Reset Method (Useful for Sign Out)
  void reset() {
    _details = AccountDetailsModel();
    _error = null;
    _isLoading = false;
    notifyListeners();
  }

  /// Upload data
  Future<void> uploadData() async {
    _clearError();
    _setLoading(true);
    try {
      // Prepare metadata
      _prepareArticleMetadata();
      // Upload data
      await AccountDetailsService.setAllDetails(_details);
    } catch (e) {
      _setError(e);
    } finally {
      _setLoading(false);
    }
  }

  void _prepareArticleMetadata() {
    _details.id = AccountDetailsService.currentUserId();
    _details.profileId ??= const Uuid().v4();
    _details.channelId ??= const Uuid().v4();
    _details.email ??= AccountDetailsService.currentEmailAddress();
    _details.createdAt ??= DateTime.now().toIso8601String();
    // this channel url will be updated manually
    _details.channelUrl ??= null;
    _details.onBoardComplete = true;
  }

  /// Set data
  /// [downloadData] gets the data and sets the state
  Future<void> downloadData() async {
    _clearError();
    _setLoading(true);
    try {
      final data = await AccountDetailsService.getAllDetails();
      _details = AccountDetailsModel.fromJson(data!);
    } catch (e) {
      _setError(e);
    } finally {
      _setLoading(false);
    }
  }

  void _clearError() {
    _error = null;
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void _setError(dynamic e) {
    debugPrint('[ACC_DETAILS_MGMT_PROVIDER]: $e');
    _error = foundation.kDebugMode
        ? e.toString()
        : 'Oops!, Something went wrong';
  }

  void notify() {
    notifyListeners();
  }
}
