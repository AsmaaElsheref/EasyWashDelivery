import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/app_localizations.dart';
import '../core/app_settings.dart';
import 'package:easy_localization/easy_localization.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _notifications = true;
  bool _sound = true;
  bool _vibration = true;

  @override
  Widget build(BuildContext context) {
    final appSettings = Provider.of<AppSettings>(context);
    final localizations = AppLocalizations.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text(localizations?.translate('settings') ?? 'الإعدادات'.tr()),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Appearance Settings
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    localizations?.translate('appearance') ?? 'المظهر',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Dark Mode Toggle
                  ListTile(
                    leading: Icon(
                      isDark ? Icons.dark_mode : Icons.light_mode,
                      color: Theme.of(context).primaryColor,
                    ),
                    title: Text(
                      localizations?.translate('dark_mode') ?? 'الوضع المظلم',
                    ),
                    trailing: Switch(
                      value: isDark,
                      onChanged: (value) {
                        appSettings.setTheme(value);
                      },
                      activeColor: Theme.of(context).primaryColor,
                    ),
                  ),
                  // Language Selection
                  ListTile(
                    leading: Icon(
                      Icons.language,
                      color: Theme.of(context).primaryColor,
                    ),
                    title: Text(
                      localizations?.translate('language') ?? 'اللغة',
                    ),
                    trailing: DropdownButton<String>(
                      value: appSettings.locale.languageCode,
                      onChanged: (value) {
                        if (value != null) {
                          appSettings.changeLanguage(value);
                        }
                      },
                      items: [
                        DropdownMenuItem(
                          value: 'ar',
                          child: Text(localizations?.translate('arabic') ?? 'العربية'.tr()),
                        ),
                        DropdownMenuItem(
                          value: 'en',
                          child: Text(localizations?.translate('english') ?? 'English'),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // App Settings
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    localizations?.translate('app_settings') ?? 'إعدادات التطبيق',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildSwitchSetting(
                    localizations?.translate('notifications') ?? 'الإشعارات',
                    localizations?.translate('receive_notifications') ?? 'تلقي إشعارات الطلبات والتحديثات',
                    _notifications,
                        (value) => setState(() => _notifications = value),
                  ),
                  _buildSwitchSetting(
                    localizations?.translate('sound') ?? 'الصوت',
                    localizations?.translate('sound_description') ?? 'تشغيل أصوت الإشعارات',
                    _sound,
                        (value) => setState(() => _sound = value),
                  ),
                  _buildSwitchSetting(
                    localizations?.translate('vibration') ?? 'الاهتزاز',
                    localizations?.translate('vibration_description') ?? 'تشغيل الاهتزاز للإشعارات',
                    _vibration,
                        (value) => setState(() => _vibration = value),
                  ),
                ],
              ),
            ),
          ),

          // باقي الكود كما هو مع الترجمة
          // ... (باقي الكود السابق مع استخدام الترجمة)

          const SizedBox(height: 24),
          // Logout Button
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () {
                _showLogoutDialog(context, localizations);
              },
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                side: BorderSide(color: Theme.of(context).colorScheme.error),
              ),
              child: Text(
                localizations?.translate('logout') ?? 'تسجيل الخروج'.tr(),
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSwitchSetting(String title, String subtitle, bool value, Function(bool) onChanged) {
    return ListTile(
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: Switch(
        value: value,
        onChanged: onChanged,
        activeColor: Theme.of(context).primaryColor,
      ),
    );
  }

  void _showLogoutDialog(BuildContext context, AppLocalizations? localizations) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(localizations?.translate('logout') ?? 'تسجيل الخروج'.tr()),
        content: Text(localizations?.translate('logout_confirmation') ?? 'هل أنت متأكد من رغبتك في تسجيل الخروج؟'.tr()),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(localizations?.translate('cancel') ?? 'إلغاء'.tr()),
          ),
          ElevatedButton(
            onPressed: () {
              // Logout logic here
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
            child: Text(localizations?.translate('confirm') ?? 'تأكيد'.tr()),
          ),
        ],
      ),
    );
  }
}
