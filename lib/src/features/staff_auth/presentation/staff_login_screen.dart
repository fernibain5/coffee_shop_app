import 'package:coffee_shop_app/src/common_widgets/responsive_center.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:coffee_shop_app/src/constants/app_sizes.dart';
import 'package:coffee_shop_app/src/features/staff_auth/presentation/controllers/staff_auth_controller.dart';
import 'package:coffee_shop_app/src/features/staff_auth/presentation/widgets/staff_login_form.dart';
import 'package:coffee_shop_app/src/utils/async_value_ui.dart';

class StaffLoginScreen extends ConsumerWidget {
  const StaffLoginScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(staffAuthControllerProvider, (_, state) {
      state.showAlertDialogOnError(context);
    });

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surfaceContainerLowest,
      body: ResponsiveCenter(
        child: Card(
          elevation: 4,
          child: Padding(
            padding: const EdgeInsets.all(Sizes.p32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Icon(Icons.coffee, size: 48),
                gapH16,
                Text(
                  'Staff Sign In',
                  style: Theme.of(context).textTheme.headlineSmall,
                  textAlign: TextAlign.center,
                ),
                Text(
                  'Point of Sale',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                  textAlign: TextAlign.center,
                ),
                gapH32,
                const StaffLoginForm(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
