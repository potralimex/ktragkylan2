// widgets/stats_header.dart
// Widget header hiển thị stats và chào mừng

import 'package:flutter/material.dart';
import '../utils/app_theme.dart';

class StatsHeader extends StatelessWidget {
  final int totalLessons;
  final int filteredCount;
  final bool isFiltered;

  const StatsHeader({
    super.key,
    required this.totalLessons,
    required this.filteredCount,
    required this.isFiltered,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 4),
      child: Row(
        children: [
          Expanded(
            child: RichText(
              text: TextSpan(
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: isDark ? Colors.grey[400] : Colors.grey[600],
                    ),
                children: [
                  TextSpan(
                    text: isFiltered
                        ? '$filteredCount result${filteredCount != 1 ? 's' : ''}'
                        : '$totalLessons lessons available',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: AppTheme.primaryBlue,
                    ),
                  ),
                  if (isFiltered) const TextSpan(text: ' found'),
                ],
              ),
            ),
          ),

          // Filter chips row
          _FilterChip(label: 'All', color: AppTheme.primaryBlue),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final Color color;

  const _FilterChip({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
