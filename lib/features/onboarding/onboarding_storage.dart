import 'dart:io';

import 'package:path_provider/path_provider.dart';

class OnboardingStorage {
  const OnboardingStorage();

  Future<File> _file() async => File(
      '${(await getApplicationSupportDirectory()).path}/edible_onboarding_v1');

  /// On any storage problem the intro is skipped rather than blocking startup.
  Future<bool> isSeen() async {
    try {
      return await (await _file())
          .exists()
          .timeout(const Duration(seconds: 2));
    } catch (_) {
      return true;
    }
  }

  Future<void> markSeen() async {
    try {
      await (await _file()).create(recursive: true);
    } catch (_) {}
  }
}
