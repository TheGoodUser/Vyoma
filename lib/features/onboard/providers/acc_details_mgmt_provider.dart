import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import 'package:vyoma/core/constants/enums/news_roles_enum.dart';
import 'package:vyoma/core/constants/enums/socials_list_enum.dart';
import 'package:vyoma/core/models/account_details_model.dart';
import 'package:vyoma/core/services/account_details_service.dart';

class AccDetailsMgmtProvider extends ChangeNotifier {
  /// Personal
  String _profileId = "";
  String _profilePicPath = "";
  String _fullName = "";
  NewsRole _role = NewsRole.publisher;
  String _phoneNo = "";

  String _error = "";

  bool _dataUploaded = false;
  bool _isUploading = false;

  bool _dataDownloaded = false;
  bool _isDownloading = false;

  /// Channel
  String _channelId = "";
  String _channelName = "";
  String _channelEmail = "";
  String _channelLogoPath = "";
  String? _channelWebUrl;
  Map<SocialsListEnum, String> _channelSocials = {}; // (optional)

  /// (Getters)
  String get profileId => _profileId;

  bool get dataUploaded => _dataUploaded;

  bool get isUploading => _isUploading;

  bool get dataDownloaded => _dataDownloaded;

  bool get isDownloading => _isDownloading;

  String get error => _error;

  bool get hasError => _error.isNotEmpty;

  // Personal
  String get profilePicPath => _profilePicPath;

  String get fullName => _fullName;

  NewsRole get role => _role;

  String get phoneNo => _phoneNo;

  // Channel
  String get channelId => _channelId;

  String get channelName => _channelName;

  String get channelEmail => _channelEmail;

  String get channelLogoPath => _channelLogoPath;

  bool get hasWebUrl => _channelWebUrl != null && _channelWebUrl!.isNotEmpty;

  String? get channelWebUrl => _channelWebUrl;

  Map<SocialsListEnum, String> get channelSocials =>
      _channelSocials; // (optional)

  /// Setters
  // Personal
  void setFullName(String fullName) {
    _fullName = fullName;
  }

  void setProfilePicPath(String path) {
    _profilePicPath = path;
    notifyListeners();
  }

  void setRole(NewsRole newRole) {
    _role = newRole;
  }

  void setPhoneNo(String phone) {
    _phoneNo = phone;
  }

  // Channel
  void setChannelName(String channelName) {
    _channelName = channelName;
  }

  void setChannelEmail(String channelEmail) {
    _channelEmail = channelEmail;
  }

  void setChannelLogoPath(String channelLogoPath) {
    _channelLogoPath = channelLogoPath;
  }

  void setChannelSocials(Map<SocialsListEnum, String> channelSocials) {
    _channelSocials = channelSocials;
  }

  void setChannelUrl(String channelUrl) {
    if (channelUrl.isNotEmpty) {
      _channelWebUrl = channelUrl;
    }
  }

  /// Reset Method (Useful for Sign Out)
  void reset() {
    // personal
    _profileId = "";
    _profilePicPath = "";
    _fullName = "";
    _role = NewsRole.publisher;
    _phoneNo = "";
    // channel
    _channelName = "";
    _channelEmail = "";
    _channelLogoPath = "";
    _channelSocials = {}; // (optional)
    _channelWebUrl = null;
    _channelId = "";

    // Others
    _error = "";

    _dataUploaded = false;
    _isUploading = false;

    _dataDownloaded = false;
    _isDownloading = false;

    notifyListeners();
  }

  /// convert the data to map (or JSON)
  Map<String, dynamic> _mappedData() {
    if (_profileId.isEmpty) {
      _profileId = const Uuid().v4();
    }
    if (_channelId.isEmpty) {
      _channelId = const Uuid().v4();
    }

    final Map<String, dynamic> userDetails = {
      "id": AccountDetailsService.currentUserId(),
      "profileId": _profileId,
      "avatarUrl": _profilePicPath,
      "name": _fullName,
      "role": _role.name,
      "email": AccountDetailsService.currentEmailAddress(),
      "phone": _phoneNo,
      "createdAt": DateTime.now().toIso8601String(),
      "channelId": _channelId,
      "channelName": _channelName,
      "channelEmail": _channelEmail,
      "channelLogo": _channelLogoPath,
      "channel_url": _channelWebUrl,
      "channelSocials": _channelSocials.map((key, value) {
        return MapEntry(key.displayName, value);
      }),
      "onBoardComplete": true,
    };
    return userDetails;
  }

  /// Upload data
  Future<void> uploadData() async {
    _isUploading = true;
    _dataUploaded = false;
    _error = "";
    notifyListeners();

    try {
      await AccountDetailsService.setAllDetails(
        AccountDetailsModel.fromJson(_mappedData()),
      );
      _dataUploaded = true;
    } catch (e) {
      _error = e.toString();
      debugPrint('[ACC_DETAILS_MGMT_PROVIDER]: $e');
      _dataUploaded = false;
      // Optionally show error to user
    } finally {
      _isUploading = false;
      notifyListeners();
    }
  }

  void resetUploadState() {
    _dataUploaded = false;
    _isUploading = false;
    _error = "";
    notifyListeners();
  }

  /// Set data
  /// [downloadData] gets the data and sets the state
  Future<void> downloadData() async {
    _isDownloading = true;
    _dataDownloaded = false;
    _error = "";
    notifyListeners();

    try {
      final data = await AccountDetailsService.getAllDetails();
      final dataModel = AccountDetailsModel.fromJson(data!);
      // personal
      _profileId = dataModel.profileId!;
      _profilePicPath = dataModel.avatarUrl!;
      _fullName = dataModel.name!;
      _role = NewsRole.values.firstWhere(
        (element) =>
            element.name.toLowerCase() == dataModel.role!.toLowerCase(),
        orElse: () => NewsRole.publisher,
      );
      _phoneNo = dataModel.phone!;
      // channel
      _channelId = dataModel.channelId!;
      _channelName = dataModel.channelName!;
      _channelEmail = dataModel.channelEmail!;
      _channelLogoPath = dataModel.channelLogo!;
      _channelWebUrl = dataModel.channelUrl;
      _channelSocials = dataModel.channelSocials!.map(
        (key, value) => MapEntry(
          SocialsListEnum.values.firstWhere(
            (element) => element.displayName.toLowerCase() == key.toLowerCase(),
          ),
          value,
        ),
      );
      _dataDownloaded = true;
    } catch (e) {
      _error = e.toString();
      debugPrint('[ACC_DETAILS_MGMT_PROVIDER]: $e');
      _dataDownloaded = false;
    } finally {
      _isDownloading = false;
      notifyListeners();
    }
  }

  void notify() {
    notifyListeners();
  }
}
