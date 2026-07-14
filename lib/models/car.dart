import 'dart:io';

import 'package:flutter/material.dart';

class Car {
  final int? id;
  final String nama;
  final String harga;
  final String deskripsi;
  final String gambarUrl;
  final String? imagePath;
  final String? videoPath;

  Car({
    this.id,
    required this.nama,
    required this.harga,
    required this.deskripsi,
    required this.gambarUrl,
    this.imagePath,
    this.videoPath,
  });

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'nama': nama,
      'harga': harga,
      'deskripsi': deskripsi,
      'gambarUrl': gambarUrl,
      'imagePath': imagePath,
      'videoPath': videoPath,
    };
  }

  factory Car.fromMap(Map<String, dynamic> map) {
    return Car(
      id: map['id'] as int?,
      nama: map['nama'] as String,
      harga: map['harga'] as String,
      deskripsi: map['deskripsi'] as String,
      gambarUrl: map['gambarUrl'] as String,
      imagePath: map['imagePath'] as String?,
      videoPath: map['videoPath'] as String?,
    );
  }

  Car copyWith({
    int? id,
    String? nama,
    String? harga,
    String? deskripsi,
    String? gambarUrl,
    String? imagePath,
    String? videoPath,
  }) {
    return Car(
      id: id ?? this.id,
      nama: nama ?? this.nama,
      harga: harga ?? this.harga,
      deskripsi: deskripsi ?? this.deskripsi,
      gambarUrl: gambarUrl ?? this.gambarUrl,
      imagePath: imagePath ?? this.imagePath,
      videoPath: videoPath ?? this.videoPath,
    );
  }

  Widget toImage({double height = 180, double? width}) {
    if (videoPath != null) {
      return Stack(
        alignment: Alignment.center,
        children: [
          _buildImageWidget(height: height, width: width),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.5),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.play_arrow_rounded, color: Colors.white, size: 36),
          ),
        ],
      );
    }
    return _buildImageWidget(height: height, width: width);
  }

  Widget _buildImageWidget({double height = 180, double? width}) {
    if (imagePath != null) {
      return Image.file(File(imagePath!), fit: BoxFit.cover, height: height, width: width,
        errorBuilder: (_, _, _) => _placeholder(height));
    }
    return Image.network(gambarUrl, fit: BoxFit.cover, height: height, width: width,
      errorBuilder: (_, _, _) => _placeholder(height));
  }

  Widget _placeholder(double h) => Container(
    height: h, color: Colors.grey[200],
    child: const Center(child: Icon(Icons.directions_car, color: Colors.grey, size: 40)),
  );
}
