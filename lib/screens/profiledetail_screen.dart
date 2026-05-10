import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfiledetailScreen extends StatelessWidget {
  ProfiledetailScreen({super.key});

  final formKey = GlobalKey<FormState>();
  final Map<String, dynamic> formData = {};

  Widget buildEmailField() {
    return TextFormField(
      decoration: const InputDecoration(
        labelText: "Email",
        border: OutlineInputBorder(),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Email is required!";
        }
        if (!RegExp(
          r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
        ).hasMatch(value)) {
          return "Invalid email";
        }
        return null; 
      },
      onChanged: (value) {
        formData["email"] = value;
      },
    );
  }

  Widget buildPasswordField() {
    return TextFormField(
      decoration: const InputDecoration(
        labelText: "Password",
        border: OutlineInputBorder(),
      ),
      obscureText: true,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Password is required!";
        }
        return null; 
      },
      onChanged: (value) {
        formData["password"] = value;
      },
    );
  }

  Widget buildSubmitButton() {
    return SizedBox(
      height: 45,
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blueAccent,
        ),
        onPressed: () {
          final isValid = formKey.currentState!.validate();

          if (isValid) {
            Get.snackbar(
              "Success",
              "Data berhasil disimpan",
              snackPosition: SnackPosition.BOTTOM,
            );
          }
        },
        
        child: const Text(
          "SUBMIT",
          style: TextStyle(
            fontSize: 16,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 23, 108, 255),
        title: const Text("SHOWROOM DITS MOTOR"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "Form Data Customer",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.blueAccent,
                ),
              ),
              const SizedBox(height: 20),
              buildEmailField(),
              const SizedBox(height: 16),
              buildPasswordField(),
              const SizedBox(height: 40),
              buildSubmitButton(),
            ],
          ),
        ),
      ),
    );
  }
}