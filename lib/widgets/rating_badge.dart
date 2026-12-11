import 'package:flutter/material.dart';

class RatingBadge extends StatelessWidget {
  const RatingBadge({super.key, required this.rating});

  final double rating;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.star_rounded, size: 18, color: theme.colorScheme.tertiary),
        const SizedBox(width: 2),
        Text(rating.toStringAsFixed(1), style: theme.textTheme.bodySmall),
      ],
    );
  }
}
