import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/car.dart';
import 'api_config.dart';
import 'database_service.dart';

class CarService {
  final DatabaseService _db = DatabaseService();

  Future<List<Car>> fetchAll() async {
    final local = await _db.getCars();
    _syncFromServer();
    return local;
  }

  void _syncFromServer() {
    http.get(Uri.parse(ApiConfig.carsUrl)).then((res) async {
      if (res.statusCode == 200) {
        final List data = json.decode(res.body);
        final cars = data.map((e) => Car.fromMap(e)).toList();
        await _db.replaceAllCars(cars);
      }
    });
  }

  Future<Car?> getById(int id) async {
    return await _db.getCar(id);
  }

  Future<int> create(Car car) async {
    final id = await _db.insertCar(car);
    http.post(
      Uri.parse(ApiConfig.carsUrl),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({...car.toMap(), 'id': id}),
    );
    return id;
  }

  Future<int> update(Car car) async {
    await _db.updateCar(car);
    http.put(
      Uri.parse(ApiConfig.carUrl(car.id!)),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(car.toMap()),
    );
    return car.id!;
  }

  Future<int> delete(int id) async {
    await _db.deleteCar(id);
    http.delete(Uri.parse(ApiConfig.carUrl(id)));
    return id;
  }
}
