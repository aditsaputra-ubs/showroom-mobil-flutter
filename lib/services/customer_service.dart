import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/customer.dart';
import 'api_config.dart';
import 'database_service.dart';

class CustomerService {
  final DatabaseService _db = DatabaseService();

  Future<List<Customer>> fetchAll() async {
    final local = await _db.getCustomers();
    _syncFromServer();
    return local;
  }

  void _syncFromServer() {
    http.get(Uri.parse(ApiConfig.customersUrl)).then((res) async {
      if (res.statusCode == 200) {
        final List data = json.decode(res.body);
        final customers = data.map((e) => Customer.fromMap(e)).toList();
        await _db.replaceAllCustomers(customers);
      }
    });
  }

  Future<int> create(Customer customer) async {
    final id = await _db.insertCustomer(customer);
    http.post(
      Uri.parse(ApiConfig.customersUrl),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({...customer.toMap(), 'id': id}),
    );
    return id;
  }

  Future<int> delete(int id) async {
    await _db.deleteCustomer(id);
    http.delete(Uri.parse(ApiConfig.customerUrl(id)));
    return id;
  }
}
