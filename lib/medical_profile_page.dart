import 'package:flutter/material.dart';

class MedicalProfilePage extends StatefulWidget {
  const MedicalProfilePage({super.key});

  @override
  State<MedicalProfilePage> createState() => _MedicalProfilePageState();
}

class _MedicalProfilePageState extends State<MedicalProfilePage> {
  bool shareBloodType = true;
  bool shareAllergies = true;
  bool shareConditions = true;
  bool shareInsurance = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Medical Profile',
          style: TextStyle(color: Colors.black),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _infoCard(),
            const SizedBox(height: 16),

            _bloodTypeCard(),
            const SizedBox(height: 16),

            _allergiesCard(),
            const SizedBox(height: 16),

            _conditionsCard(),
            const SizedBox(height: 16),

            _insuranceCard(),
            const SizedBox(height: 16),

            _emergencyInstructions(),
            const SizedBox(height: 24),

            _saveButton(),
          ],
        ),
      ),
    );
  }

  /// ---------------- INFO ----------------
  Widget _infoCard() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF1B2F9E),
        borderRadius: BorderRadius.circular(14),
      ),
      child: const Row(
        children: [
          Icon(Icons.info, color: Colors.white),
          SizedBox(width: 10),
          Expanded(
            child: Text(
              'Medical information here helps responders act faster in emergencies.',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  /// ---------------- BLOOD TYPE ----------------
  Widget _bloodTypeCard() {
    return _sectionCard(
      title: 'Blood type',
      child: Column(
        children: [
          _dropdown('Select Blood Type'),
          _shareToggle(
            value: shareBloodType,
            onChanged: (v) => setState(() => shareBloodType = v),
          ),
        ],
      ),
    );
  }

  /// ---------------- ALLERGIES ----------------
  Widget _allergiesCard() {
    return _sectionCard(
      title: 'Allergies',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 8,
            children: const [
              Chip(label: Text('Penicillin')),
              Chip(label: Text('Latex')),
              Chip(label: Text('Sulfa')),
              Chip(label: Text('Nuts')),
              Chip(label: Text('NSAIDS')),
            ],
          ),
          const SizedBox(height: 8),
          TextButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.add),
            label: const Text('Add allergies'),
          ),
          _shareToggle(
            value: shareAllergies,
            onChanged: (v) => setState(() => shareAllergies = v),
          ),
        ],
      ),
    );
  }

  /// ---------------- CONDITIONS ----------------
  Widget _conditionsCard() {
    return _sectionCard(
      title: 'Chronic conditions',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 8,
            children: const [
              Chip(label: Text('Diabetes')),
              Chip(label: Text('Hypertension')),
              Chip(label: Text('Asthma'))
            ],
          ),
          const SizedBox(height: 8),
          TextButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.add),
            label: const Text('Add conditions'),
          ),
          _shareToggle(
            value: shareConditions,
            onChanged: (v) => setState(() => shareConditions = v),
          ),
        ],
      ),
    );
  }

  /// ---------------- INSURANCE ----------------
  Widget _insuranceCard() {
    return _sectionCard(
      title: 'HMO / Insurance',
      child: Column(
        children: [
          _dropdown('Select Provider'),
          _textField('Policy number'),
          _shareToggle(
            value: shareInsurance,
            onChanged: (v) => setState(() => shareInsurance = v),
          ),
        ],
      ),
    );
  }

  /// ---------------- EMERGENCY ----------------
  Widget _emergencyInstructions() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.red,
        borderRadius: BorderRadius.circular(14),
      ),
      child: const Text(
        'Emergency Instructions\n\nProvide extra instructions responders should know during emergencies.',
        style: TextStyle(color: Colors.white),
      ),
    );
  }

  /// ---------------- SAVE ----------------
  Widget _saveButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF1B2F9E),
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
        ),
        child: const Text('Save'),
      ),
    );
  }

  /// ---------------- REUSABLE ----------------
  Widget _sectionCard({required String title, required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          child,
        ],
      ),
    );
  }

  Widget _shareToggle({
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return SwitchListTile(
      contentPadding: EdgeInsets.zero,
      title: const Text('Share with responders'),
      value: value,
      onChanged: onChanged,
    );
  }

  Widget _dropdown(String hint) {
    return DropdownButtonFormField(
      decoration: InputDecoration(hintText: hint),
      items: const [],
      onChanged: (_) {},
    );
  }

  Widget _textField(String hint) {
    return TextField(
      decoration: InputDecoration(hintText: hint),
    );
  }
}