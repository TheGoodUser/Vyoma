import 'dart:io';

import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:vyoma/core/constants/enums/supabase_storage_enums.dart';
import 'package:vyoma/core/models/account_details_model.dart';
import 'package:vyoma/core/services/network_url_validator.dart';

class AccountDetailsService {
  static final SupabaseClient _supabase = Supabase.instance.client;
  static final _userDetailsTable = "user_details";
  static final _userDetailsBucket = "user_details";

  AccountDetailsService._();

  /// RPC
  /// Check for all details filled up
  static Future<bool> isOnboardingComplete() async {
    final isComplete = await _supabase.rpc(
      'on_board_status',
      params: {'user_uuid': _supabase.auth.currentUser?.id},
    );
    return isComplete;
  }

  /// (RPC)
  /// Return the website url
  static Future<String> websiteLive(String channelId) async {
    final id = currentUserId();
    if (id == null) {
      throw Exception("Logout and try again!");
    }

    if (channelId.isNotEmpty) {
      final url = await _supabase.rpc(
        'website_live',
        params: {'channel_id': channelId},
      );

      return url;
    }

    return "";
  }

  static String? currentEmailAddress() {
    final email = _supabase.auth.currentUser?.email;
    return email;
  }

  static String? currentUserId() {
    final id = _supabase.auth.currentUser?.id;
    return id;
  }

  static Future<String> _uploadToStorage(
    String profileId,
    UserDetailsStorage type,
    String imagePath,
  ) async {
    // extension
    final ext = imagePath.split('.').last;
    // image's bucket path
    final path = type == UserDetailsStorage.profilePic
        ? '$profileId/profile_pic.$ext'
        : '$profileId/channel_logo.$ext';

    final bucketObj = _supabase.storage.from(_userDetailsBucket);

    // upload
    await bucketObj.upload(
      path,
      File(imagePath),
      fileOptions: FileOptions(upsert: true),
    );

    // get public URL
    final publicUrl = bucketObj.getPublicUrl(path);
    return publicUrl;
  }

  /// uploads (personal + channel details)
  static setAllDetails(AccountDetailsModel data) async {
    final id = currentUserId();
    if (id == null) return;

    // replace all the local image url to network url's
    // 1. profile pic
    if (!isNetworkUrl(data.avatarUrl!)) {
      String? publicUrl = await _uploadToStorage(
        data.profileId!,
        UserDetailsStorage.profilePic,
        data.avatarUrl!,
      );
      data.avatarUrl = publicUrl;
    }
    // 2. channel logo
    if (!isNetworkUrl(data.channelLogo!)) {
      String? publicUrl = await _uploadToStorage(
        data.profileId!,
        UserDetailsStorage.channelLogo,
        data.channelLogo!,
      );
      data.channelLogo = publicUrl;
    }

    await _supabase.from(_userDetailsTable).upsert(data.toJson());
  }

  /// returns (personal + channel details) OR null
  static Future<Map<String, dynamic>?> getAllDetails() async {
    final id = currentUserId();
    if (id == null) return null;
    return await _supabase
            .from(_userDetailsTable)
            .select()
            .eq('id', id)
            .single()
        as Map<String, dynamic>?;
  }
}
