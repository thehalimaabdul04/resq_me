import 'package:flutter/material.dart';
import 'models/emergency_contact.dart';

class AddEmergencyContactPage extends StatefulWidget {
  const AddEmergencyContactPage({super.key});

  @override
  State<AddEmergencyContactPage> createState() =>
      _AddEmergencyContactPageState();
}

class _AddEmergencyContactPageState extends State<AddEmergencyContactPage> {
  final nameCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();
  String relationship = 'Family';
  bool isPrimary = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Emergency Contact')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(labelText: 'Full Name'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: phoneCtrl,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(labelText: 'Phone Number'),
            ),
            const SizedBox(height: 12),

            DropdownButtonFormField<String>(
              value: relationship,
              items: const [
                DropdownMenuItem(value: 'Family', child: Text('Family')),
                DropdownMenuItem(value: 'Friend', child: Text('Friend')),
                DropdownMenuItem(value: 'Spouse', child: Text('Spouse')),
              ],
              onChanged: (v) => setState(() => relationship = v!),
              decoration: const InputDecoration(labelText: 'Relationship'),
            ),

            SwitchListTile(
              title: const Text('Set as Primary Emergency Contact'),
              value: isPrimary,
              onChanged: (v) => setState(() => isPrimary = v),
            ),

            const Spacer(),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(
                  context,
                  EmergencyContact(
                    name: nameCtrl.text,
                    phone: phoneCtrl.text,
                    relationship: relationship,
                    isPrimary: isPrimary,
                  ),
                );
              },
              child: const Text('Save Contact'),
            ),
          ],
        ),
      ),
    );
  }
}