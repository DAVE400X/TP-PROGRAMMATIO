import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../atoms/index.dart';
import '../molecules/index.dart';

class RegistrationForm extends StatefulWidget {
  final Function(String name, String email, String password) onRegister;
  final bool isLoading;

  const RegistrationForm({
    Key? key,
    required this.onRegister,
    this.isLoading = false,
  }) : super(key: key);

  @override
  _RegistrationFormState createState() => _RegistrationFormState();
}

class _RegistrationFormState extends State<RegistrationForm> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Veuillez entrer un email';
    }
    final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
    if (!emailRegex.hasMatch(value)) {
      return 'Veuillez entrer un email valide';
    }
    return null;
  }

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Veuillez entrer un mot de passe';
    }
    if (value.length < 6) {
      return 'Le mot de passe doit contenir au moins 6 caractères';
    }
    return null;
  }

  String? _validateName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Veuillez entrer un nom';
    }
    return null;
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      widget.onRegister(
        _nameController.text.trim(),
        _emailController.text.trim(),
        _passwordController.text,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          FormFieldMolecule(
            controller: _nameController,
            label: 'Nom',
            hint: 'Entrez votre nom',
            validator: _validateName,
          ),
          SizedBox(height: 16),
          FormFieldMolecule(
            controller: _emailController,
            label: 'Adresse e-mail',
            hint: 'Entrez votre email',
            keyboardType: TextInputType.emailAddress,
            validator: _validateEmail,
          ),
          SizedBox(height: 16),
          FormFieldMolecule(
            controller: _passwordController,
            label: 'Mot de passe',
            hint: 'Entrez votre mot de passe',
            obscureText: true,
            validator: _validatePassword,
          ),
          SizedBox(height: 24),
          CustomButton(
            text: 'S\'inscrire',
            onPressed: _submitForm,
            isLoading: widget.isLoading,
          ),
        ],
      ),
    );
  }
}