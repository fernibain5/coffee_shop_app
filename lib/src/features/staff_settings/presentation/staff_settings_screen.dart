import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:coffee_shop_app/src/features/staff_auth/application/staff_auth_service.dart';
import 'package:coffee_shop_app/src/features/staff_auth/presentation/controllers/staff_auth_controller.dart';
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
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text('Sign Out'),
            onTap: isLoading
                ? null
                : () => ref
                    .read(staffAuthControllerProvider.notifier)
                    .logout(),
          ),
        ],
      ),
    );
  }
}
