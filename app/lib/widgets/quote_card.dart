import 'package:flutter/material.dart';
import 'package:quivow_app/core/theme/app_theme.dart';
import 'package:quivow_app/widgets/quivow_card.dart';

class QuoteCard extends StatelessWidget {
  const QuoteCard({
    required this.text,
    required this.attribution,
    super.key,
  });

  final String text;
  final String attribution;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    return QuivowCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            text,
            style: theme.bodyLarge?.copyWith(height: 1.5),
          ),
          const SizedBox(height: 12),
          Text(
            '— $attribution',
            style: theme.bodyMedium?.copyWith(
              color: QuivowColors.muted,
              fontStyle: FontStyle.italic,
            ),
          ),
        ],
      ),
    );
  }
}
