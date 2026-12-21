import 'package:app/core/theme.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import 'language_toggle.dart';

class ChangeLanguage extends StatelessWidget {
  const ChangeLanguage({super.key});

  @override
  Widget build(BuildContext context) {
    final isArabic = context.locale.languageCode == 'ar';
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 10),
      child: Row(
        children: [
          Icon(Icons.language, size: 25),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.tr("اللغة"),
                  style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600,color: darkBackgroundColor),
                ),
                const SizedBox(height: 2),
                Text(
                  isArabic ? context.tr("العربية") : context.tr("الإنجليزية"),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          LanguageToggle(colorScheme: colorScheme,isArabic: isArabic,)
        ],
      ),
    );
  }
}