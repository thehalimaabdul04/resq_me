class EmergencyContact {
  final String name;
  final String phone;
  final String relationship;
  final bool isPrimary;

  EmergencyContact({
    required this.name,
    required this.phone,
    required this.relationship,
    this.isPrimary = false,
  });
}