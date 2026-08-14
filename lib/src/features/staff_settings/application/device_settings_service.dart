import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:coffee_shop_app/src/constants/shared_preferences_keys.dart';
import 'package:coffee_shop_app/src/features/staff_settings/domain/device_mode.dart';

part 'device_settings_service.g.dart';

class DeviceSettingsService {
  Future<DeviceMode> getMode() async {
    final prefs = await SharedPreferences.getInstance();
    return DeviceMode.fromName(
        prefs.getString(SharedPreferencesKeys.deviceMode));
  }

  Future<void> setMode(DeviceMode mode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(SharedPreferencesKeys.deviceMode, mode.name);
  }
}

@Riverpod(keepAlive: true)
DeviceSettingsService deviceSettingsService(Ref ref) => DeviceSettingsService();

@riverpod
class DeviceModeController extends _$DeviceModeController {
  @override
  Future<DeviceMode> build() {
    return ref.watch(deviceSettingsServiceProvider).getMode();
  }

  Future<void> setMode(DeviceMode mode) async {
    await ref.read(deviceSettingsServiceProvider).setMode(mode);
    state = AsyncData(mode);
  }
}
