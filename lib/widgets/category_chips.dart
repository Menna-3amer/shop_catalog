import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shop_catalog/providers/categories_provider.dart';

class CategoryChips extends ConsumerWidget {
  const CategoryChips({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categories = ref.watch(categoriesProvider);
    final selected = ref.watch(selectedCategoryProvider);
    final notifier = ref.read(selectedCategoryProvider.notifier);

    return categories.when(
      loading: () => const SizedBox(height: 52),
      error: (error, stackTrace) => const SizedBox.shrink(),
      data: (items) {
        return SizedBox(
          height: 52,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            itemCount: items.length + 1,
            separatorBuilder: (context, index) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              if (index == 0) {
                return ChoiceChip(
                  label: const Text('All'),
                  selected: selected == null,
                  onSelected: (_) => notifier.select(null),
                );
              }
              final category = items[index - 1];
              return ChoiceChip(
                label: Text(category.name),
                selected: selected == category.slug,
                onSelected: (_) => notifier.select(category.slug),
              );
            },
          ),
        );
      },
    );
  }
}
