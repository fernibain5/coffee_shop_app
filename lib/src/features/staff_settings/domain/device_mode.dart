enum DeviceMode {
  cashier,
  tablet;

  /// Matches the backend's `OrderChannel` enum value for orders submitted
  /// from this device.
  String get channel => name;

  static DeviceMode fromName(String? raw) => DeviceMode.values.firstWhere(
        (m) => m.name == raw,
        orElse: () => DeviceMode.cashier,
      );
}
