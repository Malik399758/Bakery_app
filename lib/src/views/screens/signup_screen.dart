
import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_textfield.dart';


class SignUpScreen extends StatelessWidget {
  const SignUpScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Column(
                  children: [
                    CircleAvatar(radius: 30, backgroundColor: AppColors.greyPlaceholder, child: const Text("Logo")),
                    const SizedBox(height: 12),
                    const Text("Sign Up", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.primary)),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              const CustomTextField(label: "Name", hint: "Enter your full name"),
              const SizedBox(height: 16),
              const CustomTextField(label: "Email", hint: "Enter your email"),
              const SizedBox(height: 16),
              const CustomTextField(label: "Phone Number", hint: "Enter your phone number"),
              const SizedBox(height: 16),
              const CustomTextField(label: "Password", hint: "Create password", isPassword: true),
              const SizedBox(height: 24),
              CustomButton(
                text: "Sign Up",
                onPressed: () => Navigator.pushReplacementNamed(context, '/home'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}