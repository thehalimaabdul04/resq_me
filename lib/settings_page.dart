import 'package:flutter/material.dart';
import 'medical_profile_page.dart'; 
import 'personal_profile_page.dart';
import 'emergency_contacts/emergency_contacts_page.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool muteNotifications = false;
  bool liveLocation = true;
  bool contactAutoAlert = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Settings',
          style: TextStyle(color: Colors.black),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// ACCOUNT
            _sectionTitle('Account'),
            _card([
              _listItem(
                Icons.medical_information_outlined,
                'Medical profile',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const MedicalProfilePage(),
                    ),
                  );
                },
              ),
              _listItem(
                Icons.person_outline,
                'Account profile',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const PersonalProfilePage(),
                    ),
                  );
                },
              ),
              _listItem(
                Icons.contacts_outlined,
                'Emergency contact',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const EmergencyContactsPage(),
                    ),
                  );
                },
              ),
            ]),

            /// NOTIFICATIONS
            _sectionTitle('Notification'),
            _card([
              _switchItem(
                Icons.notifications_off_outlined,
                'Mute notifications',
                muteNotifications,
                (v) => setState(() => muteNotifications = v),
              ),
              _switchItem(
                Icons.location_on_outlined,
                'Live location sharing',
                liveLocation,
                (v) => setState(() => liveLocation = v),
                subtitle: 'Live location will be shared during emergency',
              ),
              _switchItem(
                Icons.wifi_protected_setup_outlined,
                'Contact-auto alert',
                contactAutoAlert,
                (v) => setState(() => contactAutoAlert = v),
                subtitle: 'Your contact will automatically be alerted',
              ),
            ]),

            /// APP PREFERENCE
            _sectionTitle('App preference'),
            _card([
              _listItem(
                Icons.language_outlined,
                'Language',
                trailing: const Text('English'),
              ),
            ]),

            /// PRIVACY
            _sectionTitle('Privacy'),
            _card([
              _listItem(Icons.lock_outline, 'Privacy & Data'),
              _listItem(Icons.policy_outlined, 'Privacy Policy'),
              _listItem(Icons.description_outlined, 'Terms of Service'),
            ]),

            /// SUPPORT
            _sectionTitle('Support'),
            _card([
              _listItem(Icons.info_outline, 'About ResQMe'),
              _listItem(Icons.help_outline, 'Help center'),
              _listItem(Icons.support_agent_outlined, 'Contact support'),
            ]),

            /// DANGER ZONE
            _sectionTitle('Danger Zone'),
            Container(
              decoration: BoxDecoration(
                color: const Color(0xFFFFEAEA),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const ListTile(
                leading: Icon(Icons.delete_outline, color: Colors.red),
                title: Text(
                  'Delete Account',
                  style: TextStyle(color: Colors.red),
                ),
                subtitle: Text(
                  'Permanently erase all your data',
                  style: TextStyle(color: Colors.redAccent),
                ),
              ),
            ),

            const SizedBox(height: 20),

            /// LOGOUT
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.logout),
                label: const Text('Logout'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF9E9ED6),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 12),

            const Center(
              child: Text(
                'Version 1.1 (MVP)',
                style: TextStyle(color: Colors.grey),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String text) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Text(
          text,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.grey,
          ),
        ),
      );

  Widget _card(List<Widget> children) => Container(
        margin: const EdgeInsets.only(bottom: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(children: children),
      );

  Widget _listItem(
    IconData icon,
    String title, {
    Widget? trailing,
    VoidCallback? onTap,
  }) =>
      ListTile(
        leading: CircleAvatar(
          backgroundColor: const Color(0xFFE8E8FF),
          child: Icon(icon, color: Colors.indigo),
        ),
        title: Text(title),
        trailing: trailing ?? const Icon(Icons.chevron_right),
        onTap: onTap,
      );

  Widget _switchItem(
    IconData icon,
    String title,
    bool value,
    ValueChanged<bool> onChanged, {
    String? subtitle,
  }) =>
      SwitchListTile(
        secondary: CircleAvatar(
          backgroundColor: const Color(0xFFE8E8FF),
          child: Icon(icon, color: Colors.indigo),
        ),
        title: Text(title),
        subtitle: subtitle != null ? Text(subtitle) : null,
        value: value,
        onChanged: onChanged,
      );
}