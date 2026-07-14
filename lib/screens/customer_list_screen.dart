import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../models/customer.dart';
import '../services/customer_service.dart';
import '../theme.dart';

class CustomerListScreen extends StatefulWidget {
  const CustomerListScreen({super.key});

  @override
  State<CustomerListScreen> createState() => _CustomerListScreenState();
}

class _CustomerListScreenState extends State<CustomerListScreen> {
  final CustomerService _customerService = CustomerService();
  List<Customer> _customers = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadCustomers();
  }

  Future<void> _loadCustomers() async {
    setState(() => _isLoading = true);
    _customers = await _customerService.fetchAll();
    if (mounted) setState(() => _isLoading = false);
  }

  Future<void> _deleteCustomer(Customer customer) async {
    final confirm = await Get.dialog<bool>(
      AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text("Hapus Customer"),
        content: Text("Yakin ingin menghapus ${customer.nama}?"),
        actions: [
          TextButton(onPressed: () => Get.back(result: false), child: const Text("Batal")),
          TextButton(
            onPressed: () => Get.back(result: true),
            child: const Text("Hapus", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
    if (confirm == true) {
      await _customerService.delete(customer.id!);
      Get.snackbar("Berhasil", "${customer.nama} berhasil dihapus", snackPosition: SnackPosition.BOTTOM);
      _loadCustomers();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Daftar Customer")),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator(color: AppTheme.primary))
          : _customers.isEmpty
              ? Center(child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.people_outline_rounded, size: 80, color: Colors.grey[300]),
                    const SizedBox(height: 16),
                    Text("Belum ada customer", style: TextStyle(fontSize: 18, color: Colors.grey[500])),
                  ],
                ))
              : RefreshIndicator(
                  onRefresh: _loadCustomers,
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: _customers.length,
                    itemBuilder: (_, i) => _buildItem(_customers[i]),
                  ),
                ),
    );
  }

  Widget _buildItem(Customer customer) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Dismissible(
        key: Key(customer.id.toString()),
        direction: DismissDirection.endToStart,
        background: Container(
          alignment: Alignment.centerRight,
          padding: const EdgeInsets.only(right: 24),
          decoration: BoxDecoration(
            color: Colors.red,
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Icon(Icons.delete_rounded, color: Colors.white, size: 28),
        ),
        confirmDismiss: (_) async { await _deleteCustomer(customer); return false; },
        child: Container(
          decoration: AppTheme.cardDecoration,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 24,
                  backgroundColor: AppTheme.primary.withValues(alpha: 0.1),
                  child: const Icon(Icons.person_rounded, color: AppTheme.primary, size: 28),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(customer.nama, style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w600, color: AppTheme.primaryDark)),
                      const SizedBox(height: 4),
                      Text(customer.email, style: TextStyle(fontSize: 13, color: Colors.grey[600])),
                      Text(customer.alamat, maxLines: 1, overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 12, color: Colors.grey[500])),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
