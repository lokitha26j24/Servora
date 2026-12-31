import 'package:flutter/material.dart';

import '../services/auth_service.dart';

class PersonalDetailsData {
  const PersonalDetailsData({
    required this.fullName,
    required this.dateOfBirth,
    required this.email,
    required this.phone,
    required this.address,
  });

  final String fullName;
  final String dateOfBirth;
  final String email;
  final String phone;
  final String address;
}

class PersonalDetailsForm extends StatefulWidget {
  const PersonalDetailsForm({
    super.key,
    required this.onSubmit,
    this.submitLabel = 'Submit Application',
    this.initialName = '',
    this.initialEmail = '',
    this.initialPhone = '',
  });

  final ValueChanged<PersonalDetailsData> onSubmit;
  final String submitLabel;
  final String initialName;
  final String initialEmail;
  final String initialPhone;

  @override
  State<PersonalDetailsForm> createState() => _PersonalDetailsFormState();
}

class _PersonalDetailsFormState extends State<PersonalDetailsForm> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  final _dobController = TextEditingController();
  late final TextEditingController _emailController;
  late final TextEditingController _phoneController;
  final _addressController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.initialName);
    _emailController = TextEditingController(text: widget.initialEmail);
    _phoneController = TextEditingController(text: widget.initialPhone);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _dobController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  String? _validateDob(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) return 'Please enter your date of birth';
    if (!RegExp(r'^\d{2}/\d{2}/\d{4}$').hasMatch(trimmed)) {
      return 'Use DD/MM/YYYY format';
    }
    return null;
  }

  String? _validateAddress(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) return 'Please enter your address';
    if (trimmed.length < 10) return 'Enter a complete address';
    return null;
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    widget.onSubmit(
      PersonalDetailsData(
        fullName: _nameController.text.trim(),
        dateOfBirth: _dobController.text.trim(),
        email: _emailController.text.trim(),
        phone: _phoneController.text.trim(),
        address: _addressController.text.trim(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextFormField(
            controller: _nameController,
            decoration: const InputDecoration(
              labelText: 'Full Name',
              prefixIcon: Icon(Icons.person_outline),
            ),
            textInputAction: TextInputAction.next,
            validator: AuthService.validateName,
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _dobController,
            decoration: const InputDecoration(
              labelText: 'Date of Birth (DD/MM/YYYY)',
              prefixIcon: Icon(Icons.calendar_today_outlined),
            ),
            keyboardType: TextInputType.datetime,
            textInputAction: TextInputAction.next,
            validator: _validateDob,
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _emailController,
            decoration: const InputDecoration(
              labelText: 'Email',
              prefixIcon: Icon(Icons.email_outlined),
            ),
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
            validator: AuthService.validateEmail,
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _phoneController,
            decoration: const InputDecoration(
              labelText: 'Phone Number',
              prefixIcon: Icon(Icons.phone_outlined),
            ),
            keyboardType: TextInputType.phone,
            textInputAction: TextInputAction.next,
            validator: AuthService.validatePhone,
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _addressController,
            decoration: const InputDecoration(
              labelText: 'Residential Address',
              prefixIcon: Icon(Icons.home_outlined),
            ),
            maxLines: 3,
            textInputAction: TextInputAction.done,
            validator: _validateAddress,
          ),
          const SizedBox(height: 24),
          ElevatedButton(onPressed: _submit, child: Text(widget.submitLabel)),
        ],
      ),
    );
  }
}
