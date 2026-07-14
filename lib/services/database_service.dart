import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/car.dart';
import '../models/customer.dart';

class DatabaseService {
  static final DatabaseService _instance = DatabaseService._internal();
  factory DatabaseService() => _instance;
  DatabaseService._internal();

  Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'showroom.db');

    return await openDatabase(
      path,
      version: 3,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE cars (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nama TEXT NOT NULL,
        harga TEXT NOT NULL,
        deskripsi TEXT NOT NULL,
        gambarUrl TEXT NOT NULL,
        imagePath TEXT,
        videoPath TEXT
      )
    ''');

    await _seedData(db);

    await db.execute('''
      CREATE TABLE customers (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nama TEXT NOT NULL,
        email TEXT NOT NULL,
        alamat TEXT NOT NULL,
        password TEXT NOT NULL
      )
    ''');
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      await db.execute('''
        CREATE TABLE customers (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          nama TEXT NOT NULL,
          email TEXT NOT NULL,
          alamat TEXT NOT NULL,
          password TEXT NOT NULL
        )
      ''');
    }
    if (oldVersion < 3) {
      await db.execute('ALTER TABLE cars ADD COLUMN videoPath TEXT');
    }
  }

  Future<void> _seedData(Database db) async {
    final cars = [
      Car(
        nama: "AVANZA VELOZ",
        harga: "RP.168.000.000",
        deskripsi:
            "mobil MPV keluarga yang tangguh dan irit bahan bakar,Mesin 1.5L,Transmisi Matic,RWD",
        gambarUrl:
            "https://upload.wikimedia.org/wikipedia/commons/7/73/2020_Toyota_Avanza_1.5_Veloz_%28front%29%2C_West_Surabaya_03.jpg",
      ),
      Car(
        nama: "CHERY TIGGO 8",
        harga: "RP.320.000.000",
        deskripsi:
            "SUV premium 7 penumpang yang memadukan kabin luas,Mesin: 1.6L,Transmisi: Otomatis 7 (7 Percepatan DCT),RWD",
        gambarUrl:
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQU3mq1eI5s8VKZWg8_xNWeX62Uko8788eh8w&s",
      ),
      Car(
        nama: "TOYOTA KIJANG INNOVA REBORN",
        harga: "RP.400.000.000",
        deskripsi:
            "MPV keluarga yang sangat populer di Indonesia, dikenal karena ketangguhan mesinnya, kenyamanan kabin, serta nilai jual kembali yang stabil. Mobil ini memiliki kapasitas 7 penumpang, dilengkapi fitur modern, Mesin Bensin ((1.998) cc Dual VVT-i) dan Mesin Diesel ((2.393) cc)GD-FTV VNT Intercooler",
        gambarUrl:
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTfRj_pW59HS2PQOu5MV_WS5oyK8rjN_gF2GA&s",
      ),
      Car(
        nama: "Toyota Camry",
        harga: "RP.450.000.000",
        deskripsi:
            "sedan kelas menengah atas yang diproduksi oleh Toyota dengan desain yang mewah, terkenal sebagai standar kenyamanan premium, mobil ini menawarkan kombinasi performa mesin yang tangguh, kabin yang sangat senyap,Mesin Hybrid tenaga 2.7 CC",
        gambarUrl:
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQWRSfUoLJV0tNfRChwGYAjcVDcTOhgiAoPnw&s",
      ),
      Car(
        nama: "Toyota Fortuner",
        harga: "RP.195.000.000",
        deskripsi:
            "SUV (Sport Utility Vehicle) kelas menengah yang sangat populer karena bermesin Diesel 2.8 CC dan memadukan ketangguhan melibas berbagai medan dengan kenyamanan dan kemewahan untuk penggunaan sehari-hari",
        gambarUrl:
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRF8Zun4bXJdXaNnXQsFJU2pCV-erMR4SNuyg&s",
      ),
    ];

    for (final car in cars) {
      await db.insert('cars', car.toMap());
    }
  }

  Future<List<Car>> getCars() async {
    final db = await database;
    final maps = await db.query('cars', orderBy: 'id DESC');
    return maps.map((map) => Car.fromMap(map)).toList();
  }

  Future<Car?> getCar(int id) async {
    final db = await database;
    final maps = await db.query('cars', where: 'id = ?', whereArgs: [id]);
    if (maps.isEmpty) return null;
    return Car.fromMap(maps.first);
  }

  Future<int> insertCar(Car car) async {
    final db = await database;
    return await db.insert('cars', car.toMap());
  }

  Future<int> updateCar(Car car) async {
    final db = await database;
    return await db.update(
      'cars',
      car.toMap(),
      where: 'id = ?',
      whereArgs: [car.id],
    );
  }

  Future<int> deleteCar(int id) async {
    final db = await database;
    return await db.delete('cars', where: 'id = ?', whereArgs: [id]);
  }

  Future<List<Customer>> getCustomers() async {
    final db = await database;
    final maps = await db.query('customers', orderBy: 'id DESC');
    return maps.map((map) => Customer.fromMap(map)).toList();
  }

  Future<int> insertCustomer(Customer customer) async {
    final db = await database;
    return await db.insert('customers', customer.toMap());
  }

  Future<int> deleteCustomer(int id) async {
    final db = await database;
    return await db.delete('customers', where: 'id = ?', whereArgs: [id]);
  }

  Future<void> replaceAllCars(List<Car> cars) async {
    final db = await database;
    await db.transaction((txn) async {
      await txn.delete('cars');
      for (final car in cars) {
        await txn.insert('cars', car.toMap());
      }
    });
  }

  Future<void> replaceAllCustomers(List<Customer> customers) async {
    final db = await database;
    await db.transaction((txn) async {
      await txn.delete('customers');
      for (final customer in customers) {
        await txn.insert('customers', customer.toMap());
      }
    });
  }
}
