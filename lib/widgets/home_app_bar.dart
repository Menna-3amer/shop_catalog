import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shop_catalog/providers/auth_provider.dart';
import 'package:shop_catalog/providers/favorites_provider.dart';
import 'package:shop_catalog/providers/theme_provider.dart';
import 'package:shop_catalog/router/app_router.dart';

class HomeAppBar extends ConsumerWidget implements PreferredSizeWidget {
  const HomeAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final user = ref.watch(authProvider);
    final favoritesCount = ref.watch(
      favoritesProvider.select((items) => items.length),
    );

    return AppBar(
      title: Text(
        user == null ? 'Shop' : 'Hi, ${user.name}',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      actions: [
        IconButton(
          onPressed: () =>
              ref.read(themeModeProvider.notifier).setDark(value: !isDark),
          tooltip: 'Toggle theme',
          icon: Icon(isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined),
        ),
        IconButton(
          onPressed: () => context.push(AppRoutes.favorites),
          tooltip: 'Favorites',
          icon: Badge(
            isLabelVisible: favoritesCount > 0,
            label: Text('$favoritesCount'),
            child: const Icon(Icons.favorite_border),
          ),
        ),
        IconButton(
          onPressed: () => ref.read(authProvider.notifier).logout(),
          tooltip: 'Log out',
          icon: const Icon(Icons.logout),
        ),
      ],
    );
  }
}
