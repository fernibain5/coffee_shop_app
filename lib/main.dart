import 'package:coffee_shop_app/src/app_bootstrap.dart';
import 'package:coffee_shop_app/src/features/auth/application/auth_service.dart';
import 'package:coffee_shop_app/src/features/staff_auth/application/staff_auth_service.dart';
import 'package:coffee_shop_app/src/utils/platform_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: '.env');

  final container = ProviderContainer();

  try {
    if (isDesktopPlatform) {
      await container.read(staffAuthServiceProvider).checkAndRestoreSession();
    } else {
      await container.read(authServiceProvider).checkAndRestoreSession();
    }
  } catch (e) {
    debugPrint('Error restoring session: $e');
  }

  final root = AppBootstrap().createRootWidget(container: container);
  runApp(root);
}
