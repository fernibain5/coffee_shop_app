import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:coffee_shop_app/src/features/staff_auth/application/staff_auth_service.dart';
import 'package:coffee_shop_app/src/features/staff_auth/presentation/controllers/staff_auth_controller.dart';
import 'package:coffee_shop_app/src/features/staff_settings/application/device_settings_service.dart';
import 'package:coffee_shop_app/src/features/staff_settings/domain/device_mode.dart';
import 'package:coffee_shop_app/src/utils/async_value_ui.dart';

class StaffSettingsScreen extends ConsumerWidget {
  const StaffSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(staffAuthControllerProvider, (_, state) {
      state.showAlertDialogOnError(context);
    });

    final user = ref.watch(staffAuthServiceProvider).currentUser;
    final isLoading = ref.watch(staffAuthControllerProvider).isLoading;
    final deviceMode = ref.watch(deviceModeControllerProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (user != null) ...[
            ListTile(
              leading: const Icon(Icons.person),
              title: Text(user.name),
              subtitle: Text('${user.email} · ${user.role.name}'),
            ),
            const Divider(),
          ],
          const ListTile(
            leading: Icon(Icons.point_of_sale),
            title: Text('Device mode'),
            subtitle: Text(
              'Cashier opens the drawer and prints tickets; tablet does neither.',
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: deviceMode.when(
              data: (mode) => SegmentedButton<DeviceMode>(
                segments: const [
                  ButtonSegment(
                    value: DeviceMode.cashier,
                    label: Text('Cashier'),
                    icon: Icon(Icons.point_of_sale),
                  ),
                  ButtonSegment(
                    value: DeviceMode.tablet,
                    label: Text('Tablet'),
                    icon: Icon(Icons.tablet_mac),
                  ),
                ],
                selected: {mode},
                onSelectionChanged: (selection) => ref
                    .read(deviceModeControllerProvider.notifier)
                    .setMode(selection.first),
              ),
              error: (_, __) => const Text('Could not load device mode'),
              loading: () => const Center(
                child: Padding(
                  padding: EdgeInsets.all(8),
                  child: CircularProgressIndicator(),
                ),
              ),
            ),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text('Sign Out'),
            onTap: isLoading
                ? null
                : () => ref.read(staffAuthControllerProvider.notifier).logout(),
          ),
        ],
      ),
    );
  }
}
