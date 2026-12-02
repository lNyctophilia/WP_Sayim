import 'dart:io' show Platform;
import 'package:flutter/foundation.dart' show debugPrint, kIsWeb;
import 'package:in_app_update/in_app_update.dart';

/// Google Play In-App Updates servisi (yalnızca Android Play Store dağıtımları).
class InAppUpdateService {
  static bool _isChecking = false;

  /// Play Store üzerinde yeni sürüm varsa esnek (flexible), yoksa zorunlu (immediate) güncellemeyi başlatır.
  /// Debug veya Play Store dışı (sideload) kurulumlarda hata fırlatmaz, sessizce geçer.
  static Future<void> checkForUpdate() async {
    if (kIsWeb || !Platform.isAndroid || _isChecking) return;
    _isChecking = true;

    try {
      final info = await InAppUpdate.checkForUpdate();
      if (info.updateAvailability != UpdateAvailability.updateAvailable) {
        return;
      }

      if (info.flexibleUpdateAllowed) {
        final result = await InAppUpdate.startFlexibleUpdate();
        if (result == AppUpdateResult.success) {
          await InAppUpdate.completeFlexibleUpdate();
        }
      } else if (info.immediateUpdateAllowed) {
        await InAppUpdate.performImmediateUpdate();
      }
    } catch (e) {
      debugPrint('InAppUpdate check skipped: $e');
    } finally {
      _isChecking = false;
    }
  }
}
