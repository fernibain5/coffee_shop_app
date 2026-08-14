import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:coffee_shop_app/src/common_widgets/async_value_widget.dart';
import 'package:coffee_shop_app/src/constants/app_sizes.dart';
import 'package:coffee_shop_app/src/features/catalog/application/catalog_providers.dart';
import 'package:coffee_shop_app/src/features/catalog/domain/catalog_models.dart';
import 'package:coffee_shop_app/src/features/pos/presentation/widgets/cart_panel.dart';
import 'package:coffee_shop_app/src/features/pos/presentation/widgets/product_grid_item.dart';

class PosScreen extends StatelessWidget {
  const PosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Row(
        children: [
          Expanded(child: _ProductBrowser()),
          VerticalDivider(width: 1),
          CartPanel(),
        ],
      ),
    );
  }
}

class _ProductBrowser extends ConsumerStatefulWidget {
  const _ProductBrowser();

  @override
  ConsumerState<_ProductBrowser> createState() => _ProductBrowserState();
}

class _ProductBrowserState extends ConsumerState<_ProductBrowser> {
  String? _selectedCategoryId;

  @override
  Widget build(BuildContext context) {
    final categoriesAsync = ref.watch(categoriesProvider);
    final productsAsync = ref.watch(productsProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding:
              const EdgeInsets.fromLTRB(Sizes.p16, Sizes.p16, Sizes.p16, 0),
          child: AsyncValueWidget<List<CategoryModel>>(
            value: categoriesAsync,
            loadingWidget: const SizedBox(height: 40),
            errorWidget: const SizedBox.shrink(),
            data: (categories) {
              final activeCategories = categories
                  .where((c) => c.isActive)
                  .toList()
                ..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
              return SizedBox(
                height: 40,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(right: Sizes.p8),
                      child: ChoiceChip(
                        label: const Text('All'),
                        selected: _selectedCategoryId == null,
                        onSelected: (_) =>
                            setState(() => _selectedCategoryId = null),
                      ),
                    ),
                    for (final category in activeCategories)
                      Padding(
                        padding: const EdgeInsets.only(right: Sizes.p8),
                        child: ChoiceChip(
                          label: Text(category.name),
                          selected: _selectedCategoryId == category.id,
                          onSelected: (_) =>
                              setState(() => _selectedCategoryId = category.id),
                        ),
                      ),
                  ],
                ),
              );
            },
          ),
        ),
        Expanded(
          child: AsyncValueWidget<List<ProductModel>>(
            value: productsAsync,
            errorWidget: const Center(child: Text('Could not load the menu')),
            data: (products) {
              final activeProducts = products.where((p) => p.isActive);
              final filtered = _selectedCategoryId == null
                  ? activeProducts.toList()
                  : activeProducts
                      .where((p) => p.categoryId == _selectedCategoryId)
                      .toList();

              if (filtered.isEmpty) {
                return const Center(
                    child: Text('No products in this category'));
              }

              return GridView.builder(
                padding: const EdgeInsets.all(Sizes.p16),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  crossAxisSpacing: Sizes.p12,
                  mainAxisSpacing: Sizes.p12,
                  childAspectRatio: 1.2,
                ),
                itemCount: filtered.length,
                itemBuilder: (context, index) =>
                    ProductGridItem(product: filtered[index]),
              );
            },
          ),
        ),
      ],
    );
  }
}
