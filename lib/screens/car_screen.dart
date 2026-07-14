import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';

import '../models/car.dart';
import '../services/car_service.dart';
import '../theme.dart';
import 'car_form_screen.dart';

class SettingScreen extends StatefulWidget {
  const SettingScreen({super.key});

  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  final CarService _carService = CarService();
  List<Car> _cars = [];
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadCars();
  }

  Future<void> _loadCars() async {
    setState(() { _isLoading = true; _error = null; });
    try {
      _cars = await _carService.fetchAll();
      _isLoading = false;
      if (mounted) setState(() {});
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      if (mounted) setState(() {});
    }
  }

  Future<void> _deleteCar(Car car) async {
    final confirm = await Get.dialog<bool>(
      AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text("Hapus Mobil"),
        content: Text("Yakin ingin menghapus ${car.nama}?"),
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
      await _carService.delete(car.id!);
      Get.snackbar("Berhasil", "${car.nama} berhasil dihapus", snackPosition: SnackPosition.BOTTOM);
      _loadCars();
    }
  }

  Future<void> _openForm({Car? car}) async {
    await Get.to(CarFormScreen(car: car));
    _loadCars();
  }

  void _playVideo(Car car) {
    if (car.videoPath == null) return;
    final controller = VideoPlayerController.file(File(car.videoPath!));
    controller.initialize().then((_) {
      Get.dialog(
        GestureDetector(
          onTap: () {
            controller.pause();
            controller.dispose();
            Get.back();
          },
          child: Center(
            child: SizedBox(
              width: double.infinity,
              height: 300,
              child: AspectRatio(
                aspectRatio: controller.value.aspectRatio,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    VideoPlayer(controller),
                    GestureDetector(
                      onTap: () {
                        controller.value.isPlaying ? controller.pause() : controller.play();
                      },
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.4),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          controller.value.isPlaying
                              ? Icons.pause_rounded
                              : Icons.play_arrow_rounded,
                          color: Colors.white, size: 40,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        barrierDismissible: false,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("SHOWROOM DITS MOTOR")),
      body: _buildBody(),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openForm(),
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildBody() {
    if (_isLoading) return const Center(child: CircularProgressIndicator(color: AppTheme.primary));
    if (_error != null) {
      return Center(child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.cloud_off, size: 64, color: Colors.grey),
          const SizedBox(height: 16),
          Text("Error: $_error", style: const TextStyle(color: Colors.red)),
          const SizedBox(height: 16),
          ElevatedButton(onPressed: _loadCars, child: const Text("Coba Lagi")),
        ],
      ));
    }
    if (_cars.isEmpty) {
      return Center(child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.directions_car, size: 80, color: Colors.grey[300]),
          const SizedBox(height: 16),
          Text("Belum ada mobil", style: TextStyle(fontSize: 18, color: Colors.grey[500])),
          const SizedBox(height: 8),
          Text("Tap + untuk menambah mobil", style: TextStyle(color: Colors.grey[400])),
        ],
      ));
    }
    return RefreshIndicator(
      onRefresh: _loadCars,
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _cars.length,
        itemBuilder: (_, i) => _buildCarItem(_cars[i]),
      ),
    );
  }

  Widget _buildCarItem(Car car) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Dismissible(
        key: Key(car.id.toString()),
        direction: DismissDirection.endToStart,
        background: Container(
          alignment: Alignment.centerRight,
          padding: const EdgeInsets.only(right: 24),
          decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(16)),
          child: const Icon(Icons.delete_rounded, color: Colors.white, size: 28),
        ),
        confirmDismiss: (_) async { await _deleteCar(car); return false; },
        child: GestureDetector(
          onTap: () => _openForm(car: car),
          child: Container(
            decoration: AppTheme.cardDecoration,
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.horizontal(left: Radius.circular(16)),
                  child: SizedBox(
                    width: 130,
                    height: 120,
                    child: _buildCarImage(car),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(car.nama, style: const TextStyle(
                                fontSize: 15, fontWeight: FontWeight.w700, color: AppTheme.primaryDark,
                              ), maxLines: 1, overflow: TextOverflow.ellipsis),
                            ),
                            if (car.videoPath != null)
                              GestureDetector(
                                onTap: () => _playVideo(car),
                                child: Container(
                                  padding: const EdgeInsets.all(4),
                                  decoration: BoxDecoration(
                                    color: Colors.teal.withValues(alpha: 0.1),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: const Icon(Icons.videocam_rounded, color: Colors.teal, size: 18),
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(car.deskripsi, maxLines: 2, overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontSize: 12, color: Colors.grey[600], height: 1.3)),
                        const SizedBox(height: 8),
                        Text(car.harga, style: const TextStyle(
                          fontSize: 14, fontWeight: FontWeight.bold, color: Colors.green)),
                      ],
                    ),
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.only(right: 8),
                  child: Icon(Icons.chevron_right, color: Colors.grey),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCarImage(Car car) {
    if (car.videoPath != null) {
      return Stack(
        alignment: Alignment.center,
        children: [
          _imageWidget(car),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.45),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.play_arrow_rounded, color: Colors.white, size: 28),
          ),
        ],
      );
    }
    return _imageWidget(car);
  }

  Widget _imageWidget(Car car) {
    if (car.imagePath != null) {
      return Image.file(File(car.imagePath!), fit: BoxFit.cover,
        errorBuilder: (_, _, _) => _placeholder());
    }
    return Image.network(car.gambarUrl, fit: BoxFit.cover,
      errorBuilder: (_, _, _) => _placeholder());
  }

  Widget _placeholder() => Container(
    color: Colors.grey[200],
    child: const Icon(Icons.directions_car, color: Colors.grey, size: 40),
  );
}
