import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../utils/constants.dart';
import '../../utils/validators.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_text_field.dart';

class EditProfileScreen extends StatefulWidget {
  final bool showPasswordOnly;
  const EditProfileScreen({super.key, this.showPasswordOnly = false});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _phoneController;
  late String _gender;
  final _oldPasswordController = TextEditingController();
  final _newPasswordController = TextEditingController();
  String? _error;
  String? _success;

  @override
  void initState() {
    super.initState();
    final user = context.read<AuthProvider>().currentUser;
    _nameController = TextEditingController(text: user?.fullName ?? '');
    _phoneController = TextEditingController(text: user?.phone ?? '');
    _gender = user?.gender ?? 'Male';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.showPasswordOnly ? 'Change Password' : 'Edit Profile')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (_error != null)
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.only(bottom: 16),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(color: AppColors.danger.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
                  child: Text(_error!, style: const TextStyle(color: AppColors.danger)),
                ),
              if (_success != null)
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.only(bottom: 16),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(color: AppColors.success.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
                  child: Text(_success!, style: const TextStyle(color: AppColors.success)),
                ),
              if (!widget.showPasswordOnly) ...[
                CustomTextField(label: 'Full Name', controller: _nameController, prefixIcon: Icons.person_outline, validator: (v) => Validators.required(v, field: 'Full name')),
                const SizedBox(height: 14),
                DropdownButtonFormField<String>(
                  value: _gender,
                  decoration: const InputDecoration(labelText: 'Gender'),
                  items: ['Male', 'Female', 'Other'].map((g) => DropdownMenuItem(value: g, child: Text(g))).toList(),
                  onChanged: (v) => setState(() => _gender = v ?? 'Male'),
                ),
                const SizedBox(height: 14),
                CustomTextField(label: 'Phone Number', controller: _phoneController, prefixIcon: Icons.phone_outlined, keyboardType: TextInputType.phone, validator: Validators.phone),
                const SizedBox(height: 20),
                CustomButton(
                  label: 'Save Changes',
                  onPressed: () {
                    if (!_formKey.currentState!.validate()) return;
                    context.read<AuthProvider>().updateProfile(fullName: _nameController.text, gender: _gender, phone: _phoneController.text);
                    setState(() { _success = 'Profile updated successfully'; _error = null; });
                  },
                ),
                const SizedBox(height: 30),
                const Divider(),
                const SizedBox(height: 10),
              ],
              const Text('Change Password', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 14),
              CustomTextField(label: 'Current Password', controller: _oldPasswordController, obscureText: true, prefixIcon: Icons.lock_outline),
              const SizedBox(height: 14),
              CustomTextField(label: 'New Password', controller: _newPasswordController, obscureText: true, prefixIcon: Icons.lock_outline, validator: Validators.password),
              const SizedBox(height: 20),
              CustomButton(
                label: 'Update Password',
                outlined: true,
                onPressed: () {
                  final error = context.read<AuthProvider>().changePassword(_oldPasswordController.text, _newPasswordController.text);
                  setState(() {
                    if (error != null) { _error = error; _success = null; }
                    else { _success = 'Password updated successfully'; _error = null; _oldPasswordController.clear(); _newPasswordController.clear(); }
                  });
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
