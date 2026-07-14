class Customer {
  final int? id;
  final String nama;
  final String email;
  final String alamat;
  final String password;

  Customer({
    this.id,
    required this.nama,
    required this.email,
    required this.alamat,
    required this.password,
  });

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'nama': nama,
      'email': email,
      'alamat': alamat,
      'password': password,
    };
  }

  factory Customer.fromMap(Map<String, dynamic> map) {
    return Customer(
      id: map['id'] as int?,
      nama: map['nama'] as String,
      email: map['email'] as String,
      alamat: map['alamat'] as String,
      password: map['password'] as String,
    );
  }
}