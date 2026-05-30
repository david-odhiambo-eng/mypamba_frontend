import 'package:in_app_update/in_app_update.dart';

void checkForUpdates() async {
  try {
    AppUpdateInfo updateInfo = await InAppUpdate.checkForUpdate();

    if (updateInfo.updateAvailability == UpdateAvailability.updateAvailable) {
      if (updateInfo.immediateUpdateAllowed) {
        // Immediate update (forces the update)
        InAppUpdate.performImmediateUpdate().catchError((e) {
          //debugPrint("Error during immediate update: $e");
        });
      } else if (updateInfo.flexibleUpdateAllowed) {
        // Flexible update (lets user continue using app)
        InAppUpdate.startFlexibleUpdate().then((_) {
          //debugPrint("Flexible update started");
        }).catchError((e) {
          //debugPrint("Error during flexible update: $e");
        });
      }
    } else {
      //debugPrint("No updates available");
    }
  } catch (e) {
    //debugPrint("Error checking for updates: $e");
  }
}