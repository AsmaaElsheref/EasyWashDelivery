import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../app_settings.dart';

class LanguageToggle extends StatelessWidget {
  const LanguageToggle({super.key, required this.colorScheme, required this.isArabic});

  final ColorScheme colorScheme;
  final bool isArabic;

  Future<void> _toggleLanguage(BuildContext context) async {
    final isArabic = context.locale.languageCode == 'ar';
    final newLang = isArabic ? 'en' : 'ar';
    final appSettings = context.read<AppSettings>();
    await context.setLocale(Locale(newLang));
    await appSettings.changeLanguage(newLang);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _toggleLanguage(context),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
        width: 80,
        height: 35,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: colorScheme.primary.withOpacity(0.12),
        ),
        child: Stack(
          children: [
            AnimatedAlign(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeInOut,
              alignment: isArabic ? Alignment.centerRight : Alignment.centerLeft,
              child: Container(
                width: 40,
                height: 35,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: colorScheme.primary,
                  boxShadow: [
                    BoxShadow(
                      color: colorScheme.primary.withOpacity(0.35),
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                alignment: Alignment.center,
                child: Text(
                  isArabic ? 'AR' : 'EN',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ),
            Align(
              alignment: isArabic ? Alignment.centerLeft : Alignment.centerRight,
              child: SizedBox(
                width: 40,
                child: Center(
                  child: Text(
                    isArabic ? 'EN' : 'AR',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: colorScheme.onSurfaceVariant,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}