import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:coffee_shop_app/src/common_widgets/responsive_center.dart';
import 'package:coffee_shop_app/src/constants/app_sizes.dart';
import 'package:coffee_shop_app/src/features/auth/presentation/controllers/auth_controller.dart';
import 'package:coffee_shop_app/src/utils/async_value_ui.dart';

class AccountScreen extends ConsumerWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(authControllerProvider, (_, state) {
      state.showAlertDialogOnError(context);
    });

    final isLoading = ref.watch(authControllerProvider).isLoading;

    return Scaffold(
      body: SafeArea(
        child: ResponsiveCenter(
          padding: const EdgeInsets.all(Sizes.p16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              gapH24,
              OutlinedButton(
                onPressed: isLoading
                    ? null
                    : () => ref.read(authControllerProvider.notifier).logout(),
                child: isLoading
                    ? const SizedBox(
                        height: Sizes.p20,
                        width: Sizes.p20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text('Log out'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
