import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

///////////////////////////////////////////////////////////////
/// TIMELINE STEP
///////////////////////////////////////////////////////////////

class TimelineStepWidget extends StatelessWidget {
  final String title;
  final bool isCompleted;
  final IconData icon;

  const TimelineStepWidget({
    super.key,
    required this.title,
    required this.isCompleted,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(
            icon,
            color: isCompleted ? Colors.green : Colors.grey,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                fontSize: 16,
                fontWeight:
                isCompleted ? FontWeight.bold : FontWeight.normal,
                color:
                isCompleted ? Colors.black : Colors.grey,
              ),
            ),
          ),
          Icon(
            isCompleted
                ? Icons.check_circle
                : Icons.radio_button_unchecked,
            color:
            isCompleted ? Colors.green : Colors.grey,
          ),
        ],
      ),
    );
  }
}