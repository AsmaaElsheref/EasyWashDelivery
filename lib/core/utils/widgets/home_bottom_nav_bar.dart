import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class HomeBottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onTap;

  const HomeBottomNavBar({
    super.key,
    required this.selectedIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: selectedIndex,
      onTap: onTap,
      type: BottomNavigationBarType.fixed,
      selectedItemColor: const Color(0xFF0274C6),
      unselectedItemColor: Colors.grey,
      items: [
        BottomNavigationBarItem(icon: const Icon(Icons.home), label: context.tr("الرئيسية")),
        BottomNavigationBarItem(icon: const Icon(Icons.directions_car), label: context.tr("طلباتي")),
        BottomNavigationBarItem(icon: const Icon(Icons.receipt_long), label: context.tr("السجل")),
        BottomNavigationBarItem(icon: const Icon(Icons.attach_money), label: context.tr("الأرباح")),
        BottomNavigationBarItem(icon: const Icon(Icons.person), label: context.tr("الملف")),
      ],
    );
  }
}