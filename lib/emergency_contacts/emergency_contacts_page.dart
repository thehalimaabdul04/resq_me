import 'package:flutter/material.dart';
import 'models/emergency_contact.dart';
import 'add_emergency_contact_page.dart';

class EmergencyContactsPage extends StatefulWidget {
  const EmergencyContactsPage({super.key});

  @override
  State<EmergencyContactsPage> createState() => _EmergencyContactsPageState();
}

class _EmergencyContactsPageState extends State<EmergencyContactsPage> {
  final List<EmergencyContact> contacts = [
    EmergencyContact(
      name: 'John Smith',
      phone: '+234 803 000 0000',
      relationship: 'Family',
      isPrimary: true,
    ),
    EmergencyContact(
      name: 'Mary Johnson',
      phone: '+234 812 000 0000',
      relationship: 'Friend',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      appBar: AppBar(
        title: const Text('Emergency Contacts'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ...contacts.map(_contactCard),
          const SizedBox(height: 20),

          /// Add Contact
          ElevatedButton.icon(
            onPressed: () async {
              final result = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const AddEmergencyContactPage(),
                ),
              );

              if (result != null && result is EmergencyContact) {
                setState(() => contacts.add(result));
              }
            },
            icon: const Icon(Icons.add),
            label: const Text('Add Contact'),
          ),

          const SizedBox(height: 12),

          /// SOS Button
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            onPressed: () {},
            child: const Text('SOS Emergency Act'),
          ),
        ],
      ),
    );
  }

  Widget _contactCard(EmergencyContact contact) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          CircleAvatar(
            child: Text(contact.name[0]),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  contact.name,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(contact.phone),
                Text(contact.relationship,
                    style: const TextStyle(color: Colors.grey)),
              ],
            ),
          ),
          if (contact.isPrimary)
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 8,
                vertical: 4,
              ),
              decoration: BoxDecoration(
                color: Colors.indigo.shade100,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                'Primary',
                style: TextStyle(color: Colors.indigo),
              ),
            ),
        ],
      ),
    );
  }
}