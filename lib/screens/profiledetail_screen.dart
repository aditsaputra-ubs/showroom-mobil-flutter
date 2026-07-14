import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../models/customer.dart';
import '../services/customer_service.dart';
import '../theme.dart';
import 'customer_list_screen.dart';

class ProfiledetailScreen extends StatefulWidget {
  const ProfiledetailScreen({super.key});

  @override
  State<ProfiledetailScreen> createState() => _ProfiledetailScreenState();
}

class _ProfiledetailScreenState extends State<ProfiledetailScreen> {
  final formKey = GlobalKey<FormState>();
  final namaC = TextEditingController();
  final emailC = TextEditingController();
  final alamatC = TextEditingController();
  final passwordC = TextEditingController();
  final customerService = CustomerService();

  @override
  void dispose() {
    namaC.dispose();
    emailC.dispose();
    alamatC.dispose();
    passwordC.dispose();
    super.dispose();
  }

  Future<void> submitForm() async {
    if (!formKey.currentState!.validate()) return;
    await customerService.create(Customer(
      nama: namaC.text, email: emailC.text, alamat: alamatC.text, password: passwordC.text,
    ));
    Get.snackbar("Berhasil", "Data customer berhasil disimpan", snackPosition: SnackPosition.BOTTOM);
    namaC.clear(); emailC.clear(); alamatC.clear(); passwordC.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("SHOWROOM DITS MOTOR")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: AppTheme.glassDecoration,
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppTheme.primary.withValues(alpha: 0.1),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.person_add_alt_1_rounded, color: AppTheme.primary, size: 36),
                    ),
                    const SizedBox(height: 16),
                    const Text("Form Data Customer", style: TextStyle(
                      fontSize: 22, fontWeight: FontWeight.bold, color: AppTheme.primaryDark)),
                    const SizedBox(height: 24),
                    TextFormField(
                      controller: namaC,
                      decoration: AppTheme.inputDecoration("Nama Lengkap"),
                      validator: (v) => (v == null || v.isEmpty) ? "Nama wajib diisi" : null,
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      controller: emailC,
                      decoration: AppTheme.inputDecoration("Email"),
                      keyboardType: TextInputType.emailAddress,
                      validator: (v) {
                        if (v == null || v.isEmpty) return "Email wajib diisi";
                        if (!RegExp(r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9]+\.[a-zA-Z]+").hasMatch(v)) {
                          return "Email tidak valid";
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      controller: alamatC,
                      decoration: AppTheme.inputDecoration("Alamat"),
                      maxLines: 2,
                      validator: (v) => (v == null || v.isEmpty) ? "Alamat wajib diisi" : null,
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      controller: passwordC,
                      decoration: AppTheme.inputDecoration("Password"),
                      obscureText: true,
                      validator: (v) => (v == null || v.isEmpty) ? "Password wajib diisi" : null,
                    ),
                    const SizedBox(height: 28),
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        style: AppTheme.primaryButton,
                        onPressed: submitForm,
                        child: const Text("SUBMIT"),
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: OutlinedButton.icon(
                        style: AppTheme.outlineButton,
                        onPressed: () => Get.to(const CustomerListScreen()),
                        icon: const Icon(Icons.list_alt_rounded),
                        label: const Text("Lihat Daftar Customer"),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
