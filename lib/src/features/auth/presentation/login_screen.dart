import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:coffee_shop_app/src/common_widgets/responsive_scrollable_card.dart';
import 'package:coffee_shop_app/src/constants/app_sizes.dart';
import 'package:go_router/go_router.dart';
import 'package:coffee_shop_app/src/features/auth/presentation/controllers/auth_controller.dart';
import 'package:coffee_shop_app/src/features/auth/presentation/widgets/login_form.dart';
import 'package:coffee_shop_app/src/routing/app_router.dart';
import 'package:coffee_shop_app/src/utils/async_value_ui.dart';

class LoginScreen extends ConsumerWidget {
  const LoginScreen({super.key});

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
                'Sign In',
                style: Theme.of(context).textTheme.headlineSmall,
                textAlign: TextAlign.center,
              ),
              gapH24,
              const LoginForm(),
              gapH8,
              TextButton(
                onPressed: () => context.goNamed(AppRoute.register.name),
                child: const Text("Don't have an account? Register"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
