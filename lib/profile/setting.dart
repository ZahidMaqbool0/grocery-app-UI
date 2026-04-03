import 'package:flutter/material.dart';
import 'package:grocearia_app/widgets/section_title.dart';
import 'package:grocearia_app/widgets/setting_switch_tile.dart';
import 'package:grocearia_app/widgets/setting_tile.dart';

class Setting extends StatelessWidget {
  const Setting({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(title: const Text("Settings"), elevation: 0),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          SectionTitle(title: "Notifications"),
          SettingTile(icon: Icons.notifications_none, title: "Notifications"),

          SizedBox(height: 20),

          SectionTitle(title: "Preferences"),
          SettingTile(
            icon: Icons.language,
            title: "Language",
            subtitle: "English",
          ),
          SettingSwitchTile(icon: Icons.dark_mode, title: "Dark Mode"),

          SizedBox(height: 20),

          SectionTitle(title: "Security"),
          SettingTile(icon: Icons.lock_outline, title: "Change Password"),
          SettingTile(icon: Icons.security, title: "Privacy & Security"),

          SizedBox(height: 20),

          SectionTitle(title: "About"),
          SettingTile(
            icon: Icons.description_outlined,
            title: "Terms & Conditions",
          ),
          SettingTile(
            icon: Icons.privacy_tip_outlined,
            title: "Privacy Policy",
          ),
          SettingTile(
            icon: Icons.info_outline,
            title: "App Version",
            subtitle: "1.0.0",
            showArrow: false,
          ),
        ],
      ),
    );
  }
}
