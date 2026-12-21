import 'package:flutter/material.dart';

/*class DateTimeHelper {
  Future<void> pickDateRange({
    required BuildContext context,
    required TextEditingController startController,
    required TextEditingController endController,
  }) async {
    final now = DateTime.now();

    final dateRange = await showDateRangePicker(
      context: context,
      firstDate: now,
      lastDate: DateTime(now.year + 5),
      helpText: 'حدد الفترة الزمنية',
    );

    if (dateRange == null) return;

    final startTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(dateRange.start),
    );
    if (startTime == null) return;

    final endTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(dateRange.end),
    );
    if (endTime == null) return;

    final startDateTime = DateTime(
      dateRange.start.year,
      dateRange.start.month,
      dateRange.start.day,
      startTime.hour,
      startTime.minute,
    );

    final endDateTime = DateTime(
      dateRange.end.year,
      dateRange.end.month,
      dateRange.end.day,
      endTime.hour,
      endTime.minute,
    );

    if (endDateTime.isBefore(startDateTime)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('وقت النهاية يجب أن يكون بعد وقت البداية'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    startController.text = formatDateTime(startDateTime);
    endController.text = formatDateTime(endDateTime);
  }



  static String formatDateTime(DateTime dt) {
    return '${dt.day}/${dt.month}/${dt.year} '
        '${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}';
  }
}*/
