import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:coffee_shop_app/src/constants/app_colors.dart';
import 'package:coffee_shop_app/src/routing/app_router.dart';
import 'package:coffee_shop_app/src/utils/platform_utils.dart';

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final goRouter = ref.watch(goRouterProvider);
    return MaterialApp.router(
      routerConfig: goRouter,
      debugShowCheckedModeBanner: false,
      title: 'Coffee Shop',
      theme: isDesktopPlatform
          ? ThemeData(
              useMaterial3: true,
              colorScheme: staffColorScheme,
              scaffoldBackgroundColor: AppColor.coffeeCream,
            )
          : ThemeData(
              useMaterial3: true,
              colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
            ),
    );
  }
}
