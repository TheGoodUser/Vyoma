import 'package:hive_flutter/adapters.dart';
import 'package:vyoma/core/constants/strings.dart';

class OnboardStoreService {
  OnboardStoreService._();

  static final _box = Hive.box(AppStrings.userProfileStore);
  static final _keyName = 'onboard_status';

  static Future<void> update(bool isCompleted) async {
    await _box.put(_keyName, isCompleted);
  }

  static bool containsStatus() {
    if (_box.isNotEmpty && _box.containsKey(_keyName)) {
      return true;
    }
    return false;
  }

  static bool status() {
    if (_box.isEmpty) {
      throw Exception(
        'Empty box: "$_keyName", call `status()` after `containsStatus()`',
      );
    }
    return _box.get(_keyName);
  }

  static Future<void> reset() async {
    if (_box.isNotEmpty && _box.containsKey(_keyName)) {
      await _box.delete(_keyName);
    }
  }
}
