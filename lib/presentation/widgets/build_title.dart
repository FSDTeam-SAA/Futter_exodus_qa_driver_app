import 'package:exodus_diver/core/constants/app/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:exodus_diver/data/models/driver/schedule_model.dart';

import '../../core/constants/app/app_sizes.dart';
import '../../core/theme/text_style.dart';

class TitleTextWidget extends StatelessWidget {
  final String title;
  final bool usePadding;
  final IconData? icon;
  final VoidCallback? onIconTap;
  final List<ScheduleModel>? schedules; // Add schedules parameter

  const TitleTextWidget({
    super.key,
    required this.title,
    this.icon,
    this.usePadding = true,
    this.onIconTap,
    this.schedules, // Add this parameter
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
          usePadding ? AppSizes.paddingHorizontalExtraMedium : EdgeInsets.zero,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: AppText.bodySemiBold),
          if (icon != null)
            GestureDetector(
              onTap: onIconTap ?? () => _showCalendarBottomSheet(context),
              child: Container(
                height: 32,
                width: 32,
                decoration: BoxDecoration(
                  color: AppColors.secondary,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Icon(icon, size: 20, color: AppColors.background),
              ),
            ),
        ],
      ),
    );
  }

  void _showCalendarBottomSheet(BuildContext context) {
    // Get unique dates from schedules
    final scheduleDates = schedules?.map((schedule) => 
      DateTime(schedule.date.year, schedule.date.month, schedule.date.day)
    ).toSet().toList() ?? [];

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.7,
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Handle bar
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Schedule Calendar',
              style: AppText.bodySemiBold,
            ),
            const SizedBox(height: 8),
            Text(
              '${scheduleDates.length} scheduled trips',
              style: AppText.smallRegular.copyWith(
                color: AppColors.secondary,
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: _buildCustomCalendar(context, scheduleDates),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCustomCalendar(BuildContext context, List<DateTime> scheduleDates) {
    final now = DateTime.now();
    final firstDate = scheduleDates.isNotEmpty 
        ? scheduleDates.reduce((a, b) => a.isBefore(b) ? a : b)
        : now.subtract(const Duration(days: 30));
    final lastDate = scheduleDates.isNotEmpty 
        ? scheduleDates.reduce((a, b) => a.isAfter(b) ? a : b)
        : now.add(const Duration(days: 30));

    return CalendarDatePicker(
      initialDate: scheduleDates.isNotEmpty ? scheduleDates.first : now,
      firstDate: firstDate.subtract(const Duration(days: 30)),
      lastDate: lastDate.add(const Duration(days: 30)),
      selectableDayPredicate: (DateTime date) {
        // Only allow selection of dates that have schedules
        return scheduleDates.any((scheduleDate) => 
          scheduleDate.year == date.year &&
          scheduleDate.month == date.month &&
          scheduleDate.day == date.day
        );
      },
      onDateChanged: (DateTime date) {
        Navigator.pop(context);
        _handleDateSelection(context, date);
      },
    );
  }

  void _handleDateSelection(BuildContext context, DateTime selectedDate) {
    // Find schedules for the selected date
    final selectedSchedules = schedules?.where((schedule) =>
      schedule.date.year == selectedDate.year &&
      schedule.date.month == selectedDate.month &&
      schedule.date.day == selectedDate.day
    ).toList() ?? [];

    // Show details about the selected date
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Selected: ${selectedDate.toString().split(' ')[0]} - ${selectedSchedules.length} trip(s)',
        ),
        backgroundColor: AppColors.secondary,
        duration: const Duration(seconds: 3),
      ),
    );
    
    // You can add more functionality here, such as:
    // - Filtering trips by selected date
    // - Showing trip details for that date
    // - Navigating to a detailed view
  }
}