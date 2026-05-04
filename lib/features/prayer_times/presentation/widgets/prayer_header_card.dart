import 'dart:async';
import 'package:flutter/material.dart';
import 'package:prayer/core/localization/s.dart';
import '../../../../core/utils/responsive_extensions.dart';

class PrayerHeaderCard extends StatefulWidget {
  final String nextPrayerName;
  final DateTime nextPrayerTime;
  final String locationName;

  const PrayerHeaderCard({
    super.key,
    required this.nextPrayerName,
    required this.nextPrayerTime,
    required this.locationName,
  });

  @override
  State<PrayerHeaderCard> createState() => _PrayerHeaderCardState();
}

class _PrayerHeaderCardState extends State<PrayerHeaderCard> {
  Timer? _timer;
  Duration _remainingTime = Duration.zero;

  @override
  void initState() {
    super.initState();
    _updateRemainingTime();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => _updateRemainingTime());
  }

  void _updateRemainingTime() {
    final now = DateTime.now();
    if (widget.nextPrayerTime.isAfter(now)) {
      setState(() {
        _remainingTime = widget.nextPrayerTime.difference(now);
      });
    } else {
      _timer?.cancel();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String get formattedRemainingTime {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final hours = twoDigits(_remainingTime.inHours);
    final minutes = twoDigits(_remainingTime.inMinutes.remainder(60));
    final seconds = twoDigits(_remainingTime.inSeconds.remainder(60));
    return "- $hours:$minutes:$seconds";
  }

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context)!;
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(context.screenWidthPercentage(0.05)),
      decoration: BoxDecoration(
        color: theme.colorScheme.primary, // اللون الأساسي للتطبيق
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: theme.shadowColor.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.nextPrayer,
            style: theme.textTheme.titleMedium?.copyWith(color: Colors.white70),
          ),
          context.verticalSpace(0.01),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                widget.nextPrayerName,
                style: theme.textTheme.headlineLarge?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                formattedRemainingTime,
                style: theme.textTheme.headlineSmall?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          context.verticalSpace(0.02),
          Row(
            children: [
              const Icon(Icons.location_on, color: Colors.white70, size: 16),
              const SizedBox(width: 5),
              Text(
                widget.locationName,
                style: theme.textTheme.bodyMedium?.copyWith(color: Colors.white70),
              ),
            ],
          ),
        ],
      ),
    );
  }
}