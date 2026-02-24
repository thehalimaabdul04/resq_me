import 'package:flutter/material.dart';

class PersonalProfilePage extends StatefulWidget {
  const PersonalProfilePage({super.key});

  @override
  State<PersonalProfilePage> createState() => _PersonalProfilePageState();
}

class _PersonalProfilePageState extends State<PersonalProfilePage> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController(text: 'John Doe');
  final emailController = TextEditingController(text: 'johndoe@email.com');
  final phoneController = TextEditingController();
  final locationController = TextEditingController();

  String? gender;
  String? ageRange;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      appBar: AppBar(
        title: const Text('Personal Profile'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              /// Avatar
              CircleAvatar(
                radius: 40,
                backgroundColor: Colors.indigo.shade100,
                child: const Text(
                  'RM',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.indigo,
                  ),
                ),
              ),

              const SizedBox(height: 24),

              _inputCard(
                child: Column(
                  children: [
                    _textField(
                      controller: nameController,
                      label: 'Full name',
                    ),
                    const SizedBox(height: 16),
                    _textField(
                      controller: emailController,
                      label: 'Email',
                      enabled: true,
                    ),
                    const SizedBox(height: 16),
                    _textField(
                      controller: phoneController,
                      label: 'Phone number',
                      keyboardType: TextInputType.phone,
                      prefix: const Padding(
                        padding: EdgeInsets.only(right: 8),
                        child: Text('+234|'),
                      ),
                    ),
                    const SizedBox(height: 16),
                    _textField(
                      controller: locationController,
                      label: 'Location',
                      hint: 'City, State',
                    ),
                    const SizedBox(height: 16),
                    _dropdown(
                      label: 'Gender',
                      value: gender,
                      items: const ['Male', 'Female', 'Other'],
                      onChanged: (v) => setState(() => gender = v),
                    ),
                    const SizedBox(height: 16),
                    _dropdown(
                      label: 'Age range',
                      value: ageRange,
                      items: const [
                        '18 – 24',
                        '25 – 34',
                        '35 – 44',
                        '45 – 54',
                        '55+',
                      ],
                      onChanged: (v) => setState(() => ageRange = v),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              /// Save button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      Navigator.pop(context);
                    }
                  },
                  child: const Text('Save'),
                ),
              ),

              const SizedBox(height: 12),

              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cancel'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// ---------- Widgets ----------

  Widget _inputCard({required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: child,
    );
  }

  Widget _textField({
    required TextEditingController controller,
    required String label,
    bool enabled = true,
    String? hint,
    TextInputType keyboardType = TextInputType.text,
    Widget? prefix,
  }) {
    return TextFormField(
      controller: controller,
      enabled: enabled,
      keyboardType: keyboardType,
      validator: (value) {
        if (enabled && (value == null || value.isEmpty)) {
          return 'Required';
        }
        return null;
      },
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: prefix,
        border: const OutlineInputBorder(),
      ),
    );
  }

  Widget _dropdown({
    required String label,
    required String? value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return DropdownButtonFormField<String>(
      value: value,
      validator: (value) =>
          value == null ? 'Please select $label' : null,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
      items: items
          .map(
            (e) => DropdownMenuItem(
              value: e,
              child: Text(e),
            ),
          )
          .toList(),
      onChanged: onChanged,
    );
  }
}