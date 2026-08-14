// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_settings_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$deviceSettingsServiceHash() =>
    r'002efa615d75b903c374b8f07ba38bb6a231c39d';

/// See also [deviceSettingsService].
@ProviderFor(deviceSettingsService)
final deviceSettingsServiceProvider = Provider<DeviceSettingsService>.internal(
  deviceSettingsService,
  name: r'deviceSettingsServiceProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$deviceSettingsServiceHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef DeviceSettingsServiceRef = ProviderRef<DeviceSettingsService>;
String _$deviceModeControllerHash() =>
    r'9f7a67f6780dd2210d61b015a783eef71c02440e';

/// See also [DeviceModeController].
@ProviderFor(DeviceModeController)
final deviceModeControllerProvider =
    AutoDisposeAsyncNotifierProvider<DeviceModeController, DeviceMode>.internal(
  DeviceModeController.new,
  name: r'deviceModeControllerProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$deviceModeControllerHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$DeviceModeController = AutoDisposeAsyncNotifier<DeviceMode>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
