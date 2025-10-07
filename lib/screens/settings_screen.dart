import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/app_store.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final appStore = Provider.of<AppStore>(context);
    final isDarkMode = appStore.isDarkMode;
    
    return Scaffold(
      backgroundColor: isDarkMode ? Colors.black : Colors.white,
      appBar: AppBar(
        backgroundColor: isDarkMode ? Colors.black : Colors.white,
        title: Text(
          appStore.isEnglish ? 'Settings' : 'تنظیمات',
          style: TextStyle(
            color: isDarkMode ? Colors.white : Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Appearance section
          _buildSectionHeader(
            context,
            appStore.isEnglish ? 'Appearance' : 'ظاهر',
            isDarkMode,
          ),
          const SizedBox(height: 8),
          _buildSettingCard(
            context: context,
            isDarkMode: isDarkMode,
            title: appStore.isEnglish ? 'Dark Mode' : 'حالت تاریک',
            subtitle: appStore.isEnglish
                ? 'Switch between light and dark themes'
                : 'تغییر بین حالت روشن و تاریک',
            icon: Icons.dark_mode,
            trailing: Switch(
              value: isDarkMode,
              onChanged: (value) => appStore.setDarkMode(value),
              activeColor: Theme.of(context).primaryColor,
            ),
          ),
          const SizedBox(height: 16),
          
          // Language section
          _buildSectionHeader(
            context,
            appStore.isEnglish ? 'Language' : 'زبان',
            isDarkMode,
          ),
          const SizedBox(height: 8),
          _buildSettingCard(
            context: context,
            isDarkMode: isDarkMode,
            title: appStore.isEnglish ? 'Language' : 'زبان',
            subtitle: appStore.isEnglish ? 'English / فارسی' : 'فارسی / English',
            icon: Icons.language,
            onTap: () => _showLanguageDialog(context, appStore),
          ),
          const SizedBox(height: 16),
          
          // About section
          _buildSectionHeader(
            context,
            appStore.isEnglish ? 'About' : 'درباره',
            isDarkMode,
          ),
          const SizedBox(height: 8),
          _buildSettingCard(
            context: context,
            isDarkMode: isDarkMode,
            title: appStore.isEnglish ? 'Version' : 'نسخه',
            subtitle: '1.0.0',
            icon: Icons.info_outline,
          ),
          const SizedBox(height: 8),
          _buildSettingCard(
            context: context,
            isDarkMode: isDarkMode,
            title: appStore.isEnglish ? 'Privacy Policy' : 'سیاست حفظ حریم خصوصی',
            icon: Icons.privacy_tip_outlined,
            onTap: () {
              // Open privacy policy
            },
          ),
          const SizedBox(height: 8),
          _buildSettingCard(
            context: context,
            isDarkMode: isDarkMode,
            title: appStore.isEnglish ? 'Terms of Service' : 'شرایط استفاده از خدمات',
            icon: Icons.description_outlined,
            onTap: () {
              // Open terms of service
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title, bool isDarkMode) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Theme.of(context).primaryColor,
        ),
      ),
    );
  }

  Widget _buildSettingCard({
    required BuildContext context,
    required bool isDarkMode,
    required String title,
    String? subtitle,
    required IconData icon,
    Widget? trailing,
    VoidCallback? onTap,
  }) {
    return Card(
      elevation: 0,
      color: isDarkMode ? Colors.grey[900] : Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Theme.of(context).primaryColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            icon,
            color: Theme.of(context).primaryColor,
          ),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.w500,
            color: isDarkMode ? Colors.white : Colors.black,
          ),
        ),
        subtitle: subtitle != null
            ? Text(
                subtitle,
                style: TextStyle(
                  color: isDarkMode ? Colors.white70 : Colors.black54,
                ),
              )
            : null,
        trailing: trailing ?? (onTap != null
            ? Icon(
                Icons.chevron_right,
                color: isDarkMode ? Colors.white54 : Colors.black45,
              )
            : null),
        onTap: onTap,
      ),
    );
  }

  void _showLanguageDialog(BuildContext context, AppStore appStore) {
    final isDarkMode = appStore.isDarkMode;
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: isDarkMode ? Colors.grey[900] : Colors.white,
        title: Text(
          appStore.isEnglish ? 'Select Language' : 'انتخاب زبان',
          style: TextStyle(
            color: isDarkMode ? Colors.white : Colors.black,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: const Text('English'),
              leading: Radio<String>(
                value: 'en',
                groupValue: appStore.language,
                onChanged: (value) {
                  if (value != null) {
                    appStore.setLanguage(value);
                    Navigator.pop(context);
                  }
                },
                activeColor: Theme.of(context).primaryColor,
              ),
            ),
            ListTile(
              title: const Text('فارسی'),
              leading: Radio<String>(
                value: 'fa',
                groupValue: appStore.language,
                onChanged: (value) {
                  if (value != null) {
                    appStore.setLanguage(value);
                    Navigator.pop(context);
                  }
                },
                activeColor: Theme.of(context).primaryColor,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              appStore.isEnglish ? 'Cancel' : 'لغو',
              style: TextStyle(color: Theme.of(context).primaryColor),
            ),
          ),
        ],
      ),
    );
  }
}