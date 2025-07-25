import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state_provider.dart';
import '../utils/theme.dart';
import '../models/settings.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppStateProvider>(context);
    final settings = appState.settings;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: AppTheme.primaryColor,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppTheme.primaryColor, AppTheme.accentColor],
          ),
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Theme settings
                _buildSectionHeader('Theme'),
                _buildThemeSettings(settings, appState),

                const SizedBox(height: 24),

                // Game settings
                _buildSectionHeader('Game'),
                _buildGameSettings(settings, appState),

                const SizedBox(height: 24),

                // Sound settings
                _buildSectionHeader('Sound'),
                _buildSoundSettings(settings, appState),

                const SizedBox(height: 24),

                // Language settings
                _buildSectionHeader('Language'),
                _buildLanguageSettings(settings, appState),

                const SizedBox(height: 24),

                // Account settings
                _buildSectionHeader('Account'),
                _buildAccountSettings(settings, appState),

                const SizedBox(height: 24),

                // About section
                _buildSectionHeader('About'),
                _buildAboutSection(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Text(
        title,
        style: TextStyle(
          color: AppTheme.secondaryColor,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildThemeSettings(AppSettings settings, AppStateProvider appState) {
    return Card(
      color: Colors.white.withOpacity(0.1),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Dark mode toggle
            _buildSwitchSetting(
              title: 'Dark Mode',
              value: settings.isDarkMode,
              onChanged: (value) {
                setState(() {
                  settings.isDarkMode = value;
                  appState.updateThemeMode(value);
                });
              },
            ),

            const Divider(color: Colors.white24),

            // Theme option
            _buildDropdownSetting<ThemeOption>(
              title: 'Board Theme',
              value: settings.themeOption,
              items: ThemeOption.values,
              getLabel: (option) => option.toString().split('.').last,
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    settings.themeOption = value;
                    appState.saveSettings(settings);
                  });
                }
              },
            ),

            const Divider(color: Colors.white24),

            // Piece style
            _buildDropdownSetting<PieceStyle>(
              title: 'Piece Style',
              value: settings.pieceStyle,
              items: PieceStyle.values,
              getLabel: (option) => option.toString().split('.').last,
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    settings.pieceStyle = value;
                    appState.saveSettings(settings);
                  });
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGameSettings(AppSettings settings, AppStateProvider appState) {
    return Card(
      color: Colors.white.withOpacity(0.1),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Chat toggle
            _buildSwitchSetting(
              title: 'In-game Chat',
              value: settings.isChatEnabled,
              onChanged: (value) {
                setState(() {
                  settings.isChatEnabled = value;
                  appState.saveSettings(settings);
                });
              },
            ),

            const Divider(color: Colors.white24),

            // Timer toggle
            _buildSwitchSetting(
              title: 'Game Timer',
              value: settings.isTimerEnabled,
              onChanged: (value) {
                setState(() {
                  settings.isTimerEnabled = value;
                  appState.saveSettings(settings);
                });
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSoundSettings(AppSettings settings, AppStateProvider appState) {
    return Card(
      color: Colors.white.withOpacity(0.1),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Music toggle
            _buildSwitchSetting(
              title: 'Music',
              value: settings.isMusicEnabled,
              onChanged: (value) {
                setState(() {
                  settings.isMusicEnabled = value;
                  appState.saveSettings(settings);
                });
              },
            ),

            const Divider(color: Colors.white24),

            // Sound effects toggle
            _buildSwitchSetting(
              title: 'Sound Effects',
              value: settings.isSoundEffectsEnabled,
              onChanged: (value) {
                setState(() {
                  settings.isSoundEffectsEnabled = value;
                  appState.saveSettings(settings);
                });
              },
            ),

            const Divider(color: Colors.white24),

            // Voice announcer toggle
            _buildSwitchSetting(
              title: 'Voice Announcer',
              value: settings.isVoiceAnnouncerEnabled,
              onChanged: (value) {
                setState(() {
                  settings.isVoiceAnnouncerEnabled = value;
                  appState.saveSettings(settings);
                });
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLanguageSettings(
    AppSettings settings,
    AppStateProvider appState,
  ) {
    return Card(
      color: Colors.white.withOpacity(0.1),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: _buildDropdownSetting<Language>(
          title: 'Language',
          value: settings.language,
          items: Language.values,
          getLabel: (option) => option.toString().split('.').last,
          onChanged: (value) {
            if (value != null) {
              setState(() {
                settings.language = value;
                appState.saveSettings(settings);
              });
            }
          },
        ),
      ),
    );
  }

  Widget _buildAccountSettings(
    AppSettings settings,
    AppStateProvider appState,
  ) {
    return Card(
      color: Colors.white.withOpacity(0.1),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Cloud sync toggle
            _buildSwitchSetting(
              title: 'Cloud Sync',
              value: settings.isCloudSyncEnabled,
              onChanged: (value) {
                setState(() {
                  settings.isCloudSyncEnabled = value;
                  appState.saveSettings(settings);
                });
              },
            ),

            const Divider(color: Colors.white24),

            // Sign out button
            ListTile(
              title: const Text(
                'Sign Out',
                style: TextStyle(color: Colors.white),
              ),
              trailing: const Icon(Icons.logout, color: Colors.white),
              onTap: () {
                // Show sign out confirmation
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    backgroundColor: AppTheme.accentColor,
                    title: const Text(
                      'Sign Out',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    content: const Text(
                      'Are you sure you want to sign out?',
                      style: TextStyle(color: Colors.white),
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text(
                          'Cancel',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          // Sign out logic would go here
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Signed out successfully'),
                            ),
                          );
                        },
                        child: Text(
                          'Sign Out',
                          style: TextStyle(color: AppTheme.secondaryColor),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAboutSection() {
    return Card(
      color: Colors.white.withOpacity(0.1),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            ListTile(
              title: const Text(
                'Version',
                style: TextStyle(color: Colors.white),
              ),
              trailing: const Text(
                '1.0.0',
                style: TextStyle(color: Colors.white),
              ),
            ),

            const Divider(color: Colors.white24),

            ListTile(
              title: const Text(
                'Terms of Service',
                style: TextStyle(color: Colors.white),
              ),
              trailing: const Icon(
                Icons.arrow_forward_ios,
                color: Colors.white,
                size: 16,
              ),
              onTap: () {
                // Not implemented
              },
            ),

            const Divider(color: Colors.white24),

            ListTile(
              title: const Text(
                'Privacy Policy',
                style: TextStyle(color: Colors.white),
              ),
              trailing: const Icon(
                Icons.arrow_forward_ios,
                color: Colors.white,
                size: 16,
              ),
              onTap: () {
                // Not implemented
              },
            ),

            const Divider(color: Colors.white24),

            ListTile(
              title: const Text(
                'Contact Support',
                style: TextStyle(color: Colors.white),
              ),
              trailing: const Icon(
                Icons.arrow_forward_ios,
                color: Colors.white,
                size: 16,
              ),
              onTap: () {
                // Not implemented
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSwitchSetting({
    required String title,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return SwitchListTile(
      title: Text(title, style: const TextStyle(color: Colors.white)),
      value: value,
      onChanged: onChanged,
      activeColor: AppTheme.secondaryColor,
    );
  }

  Widget _buildDropdownSetting<T>({
    required String title,
    required T value,
    required List<T> items,
    required String Function(T) getLabel,
    required ValueChanged<T?> onChanged,
  }) {
    return ListTile(
      title: Text(title, style: const TextStyle(color: Colors.white)),
      trailing: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: AppTheme.secondaryColor.withOpacity(0.3),
            width: 1,
          ),
        ),
        child: DropdownButton<T>(
          value: value,
          items: items.map((item) {
            return DropdownMenuItem<T>(
              value: item,
              child: Text(
                getLabel(item),
                style: const TextStyle(color: Colors.white),
              ),
            );
          }).toList(),
          onChanged: onChanged,
          dropdownColor: AppTheme.accentColor,
          underline: const SizedBox(),
          icon: Icon(Icons.arrow_drop_down, color: AppTheme.secondaryColor),
        ),
      ),
    );
  }
}
