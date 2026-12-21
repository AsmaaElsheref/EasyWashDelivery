import 'package:flutter/material.dart';

import '../../../../../core/theme.dart';

class ProgressDot extends StatelessWidget {
  final bool active;

  const ProgressDot({
    required this.active,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        color: active ? primaryColor : Colors.grey,
        shape: BoxShape.circle,
        border: Border.all(
          color: Colors.white,
          width: 3,
        ),
      ),
    );
  }
}