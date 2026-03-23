import 'package:hive_flutter/adapters.dart';
import 'package:vyoma/core/constants/strings.dart';

class LocalStorageServices {
  /// List of all the hive boxes in the app
  static final List<String> _hiveBoxes = [
    AppStrings.articleStore,
    AppStrings.userProfileStore,
  ];

  static initHiveBoxes() async {
    await Future.wait(
      _hiveBoxes.map((boxName) async {
        if (!Hive.isBoxOpen(boxName)) {
          return await Hive.openBox(boxName);
        }
      }),
    );
  }

  static closeHiveBoxes() async {
    await Future.wait(
      _hiveBoxes.map((boxName) async {
        if (Hive.isBoxOpen(boxName)) {
          return await Hive.close();
        }
      }),
    );
  }
}
