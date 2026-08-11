import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:coffee_shop_app/src/common_widgets/responsive_scrollable_card.dart';
import 'package:coffee_shop_app/src/constants/app_sizes.dart';
import 'package:coffee_shop_app/src/features/auth/presentation/controllers/auth_controller.dart';
import 'package:coffee_shop_app/src/features/auth/presentation/widgets/register_form.dart';
import 'package:coffee_shop_app/src/routing/app_router.dart';
import 'package:coffee_shop_app/src/utils/async_value_ui.dart';

class RegisterScreen extends ConsumerWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(authControllerProvider, (_, state) {
      state.showAlertDialogOnError(context);
    });

    return Scaffold(
      body: SafeArea(
        child: ResponsiveScrollableCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Create Account',
                style: Theme.of(context).textTheme.headlineSmall,
                textAlign: TextAlign.center,
              ),
              gapH24,
              const RegisterForm(),
              gapH8,
              TextButton(
                onPressed: () => context.goNamed(AppRoute.login.name),
                child: const Text('Already have an account? Sign in'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
