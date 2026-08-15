import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:coffee_shop_app/src/constants/app_colors.dart';

const _headerImageUrl =
    'https://thumbs.dreamstime.com/b/cup-hot-coffee-coffee-beans-brown-background-long-photo-banner-website-header-design-copy-space-cafe-menu-302375792.jpg?w=992';

/// Full-bleed header photo for the product customization screen. Every
/// product uses the same fixed image today — the catalog has no
/// per-product photo field.
class ProductHeaderImage extends StatelessWidget {
  const ProductHeaderImage({super.key, this.height = 220});

  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: double.infinity,
      child: CachedNetworkImage(
        imageUrl: _headerImageUrl,
        fit: BoxFit.cover,
        fadeInDuration: const Duration(milliseconds: 200),
        placeholder: (context, url) => const _ImageFallback(),
        errorWidget: (context, url, error) => const _ImageFallback(),
      ),
    );
  }
}

class _ImageFallback extends StatelessWidget {
  const _ImageFallback();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColor.coffeeCream,
      alignment: Alignment.center,
      child: Icon(
        Icons.local_cafe_outlined,
        size: 48,
        color: AppColor.coffeeEspresso.withValues(alpha: 0.35),
      ),
    );
  }
}
