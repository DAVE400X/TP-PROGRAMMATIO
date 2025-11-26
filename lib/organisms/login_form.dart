import 'package:flutter/material.dart';
import '../atoms/index.dart';
import '../molecules/index.dart';

class LoginForm extends StatefulWidget {
  final Function(String email, String password) onLogin;
  final bool isLoading;

  const LoginForm({
    Key? key,
    required this.onLogin,
    this.isLoading = false,
  }) : super(key: key);

  @override
  _LoginFormState createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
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
    return null;
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      widget.onLogin(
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
            text: 'Se connecter',
            onPressed: _submitForm,
            isLoading: widget.isLoading,
          ),
        ],
      ),
    );
  }
}