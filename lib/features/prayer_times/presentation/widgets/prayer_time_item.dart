import 'package:flutter/material.dart';

class PrayerTimeItem extends StatelessWidget {
  final String name;
  final String time;
  final bool isActive;

  const PrayerTimeItem({
    super.key,
    required this.name,
    required this.time,
    this.isActive = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: isActive ? theme.colorScheme.primary.withOpacity(0.1) : theme.cardColor,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: isActive ? theme.colorScheme.primary : Colors.transparent,
          width: 1.5,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            name,
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
              color: isActive ? theme.colorScheme.primary : theme.textTheme.bodyLarge?.color,
            ),
          ),
          Text(
            time,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
              color: isActive ? theme.colorScheme.primary : theme.textTheme.bodyLarge?.color,
            ),
          ),
        ],
      ),
    );
  }
}