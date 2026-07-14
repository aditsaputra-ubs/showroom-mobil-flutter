import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:video_player/video_player.dart';
import 'package:get/get.dart';

import '../models/car.dart';
import '../services/car_service.dart';
import '../theme.dart';

class CarFormScreen extends StatefulWidget {
  final Car? car;
  const CarFormScreen({super.key, this.car});

  @override
  State<CarFormScreen> createState() => _CarFormScreenState();
}

class _CarFormScreenState extends State<CarFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _namaC = TextEditingController();
  final _hargaC = TextEditingController();
  final _deskripsiC = TextEditingController();
  final _gambarUrlC = TextEditingController();
  final _carService = CarService();
  final _picker = ImagePicker();
  String? _imagePath;
  String? _videoPath;
  VideoPlayerController? _videoController;

  bool get isEditing => widget.car != null;

  @override
  void initState() {
    super.initState();
    if (widget.car != null) {
      _namaC.text = widget.car!.nama;
      _hargaC.text = widget.car!.harga;
      _deskripsiC.text = widget.car!.deskripsi;
      _gambarUrlC.text = widget.car!.gambarUrl;
      _imagePath = widget.car!.imagePath;
      _videoPath = widget.car!.videoPath;
      if (_videoPath != null) _initVideo(_videoPath!);
    }
  }

  void _initVideo(String path) {
    _videoController?.dispose();
    _videoController = VideoPlayerController.file(File(path))
      ..initialize().then((_) => setState(() {}));
  }

  @override
  void dispose() {
    _namaC.dispose();
    _hargaC.dispose();
    _deskripsiC.dispose();
    _gambarUrlC.dispose();
    _videoController?.dispose();
    super.dispose();
  }

  Future<void> _ambilFoto() async {
    try {
      final xfile = await _picker.pickImage(source: ImageSource.camera, maxWidth: 1024, maxHeight: 1024);
      if (xfile != null && await File(xfile.path).exists()) {
        setState(() => _imagePath = xfile.path);
      }
    } catch (e) {
      Get.snackbar("Error", "Gagal mengambil foto", snackPosition: SnackPosition.BOTTOM);
    }
  }

  Future<void> _ambilVideo() async {
    try {
      final xfile = await _picker.pickVideo(source: ImageSource.camera);
      if (xfile != null && await File(xfile.path).exists()) {
        setState(() {
          _videoPath = xfile.path;
        });
        _initVideo(xfile.path);
      }
    } catch (e) {
      Get.snackbar("Error", "Gagal merekam video", snackPosition: SnackPosition.BOTTOM);
    }
  }

  void _playVideo() {
    if (_videoController == null || !_videoController!.value.isInitialized) return;
    Get.dialog(
      GestureDetector(
        onTap: () => Get.back(),
        child: Center(
          child: SizedBox(
            width: double.infinity,
            height: 300,
            child: AspectRatio(
              aspectRatio: _videoController!.value.aspectRatio,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  VideoPlayer(_videoController!),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        _videoController!.value.isPlaying
                            ? _videoController!.pause()
                            : _videoController!.play();
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.4),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        _videoController!.value.isPlaying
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
      barrierDismissible: true,
    );
  }

  Future<void> _pasteUrl() async {
    final data = await Clipboard.getData(Clipboard.kTextPlain);
    if (data?.text != null) {
      _gambarUrlC.text = data!.text!;
      _gambarUrlC.selection = TextSelection.fromPosition(
        TextPosition(offset: _gambarUrlC.text.length),
      );
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final car = Car(
      id: widget.car?.id,
      nama: _namaC.text,
      harga: _hargaC.text,
      deskripsi: _deskripsiC.text,
      gambarUrl: _gambarUrlC.text.isEmpty ? "https://via.placeholder.com/300" : _gambarUrlC.text,
      imagePath: _imagePath,
      videoPath: _videoPath,
    );
    if (isEditing) {
      await _carService.update(car);
      Get.snackbar("Berhasil", "Mobil berhasil diperbarui", snackPosition: SnackPosition.BOTTOM);
    } else {
      await _carService.create(car);
      Get.snackbar("Berhasil", "Mobil berhasil ditambahkan", snackPosition: SnackPosition.BOTTOM);
    }
    Get.back();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(isEditing ? "EDIT MOBIL" : "TAMBAH MOBIL")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _buildMediaSection(),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: AppTheme.glassDecoration,
                child: Column(
                  children: [
                    TextFormField(
                      controller: _namaC,
                      decoration: AppTheme.inputDecoration("Nama Mobil"),
                      validator: (v) => (v == null || v.isEmpty) ? "Nama wajib diisi" : null,
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      controller: _hargaC,
                      decoration: AppTheme.inputDecoration("Harga"),
                      validator: (v) => (v == null || v.isEmpty) ? "Harga wajib diisi" : null,
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      controller: _deskripsiC,
                      decoration: AppTheme.inputDecoration("Deskripsi"),
                      maxLines: 3,
                      validator: (v) => (v == null || v.isEmpty) ? "Deskripsi wajib diisi" : null,
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      controller: _gambarUrlC,
                      decoration: AppTheme.inputDecoration(
                        "URL Gambar (opsional)",
                        suffixIcon: IconButton(
                          icon: const Icon(Icons.paste_rounded, color: AppTheme.primary),
                          onPressed: _pasteUrl,
                          tooltip: "Paste URL",
                        ),
                      ),
                    ),
                    const SizedBox(height: 28),
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        style: AppTheme.primaryButton,
                        onPressed: _save,
                        child: Text(isEditing ? "UPDATE" : "SIMPAN"),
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

  Widget _buildMediaSection() {
    return Column(
      children: [
        if (_videoPath != null && _videoController != null && _videoController!.value.isInitialized)
          GestureDetector(
            onTap: _playVideo,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  VideoPlayer(_videoController!),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.45),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.play_arrow_rounded, color: Colors.white, size: 36),
                  ),
                ],
              ),
            ),
          )
        else if (_imagePath != null)
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.file(File(_imagePath!), height: 180, width: double.infinity, fit: BoxFit.cover),
          )
        else if (_gambarUrlC.text.isNotEmpty)
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.network(_gambarUrlC.text, height: 180, width: double.infinity, fit: BoxFit.cover,
              errorBuilder: (_, _, _) => Container(
                height: 180, color: Colors.grey[200],
                child: const Center(child: Text("Gambar tidak tersedia")),
              )),
          ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          alignment: WrapAlignment.center,
          children: [
            ElevatedButton.icon(
              onPressed: _ambilFoto,
              icon: const Icon(Icons.camera_alt_rounded),
              label: const Text("Foto"),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              ),
            ),
            ElevatedButton.icon(
              onPressed: _ambilVideo,
              icon: const Icon(Icons.videocam_rounded),
              label: const Text("Video"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              ),
            ),
            if (_imagePath != null)
              TextButton.icon(
                onPressed: () => setState(() => _imagePath = null),
                icon: const Icon(Icons.delete_rounded, color: Colors.red),
                label: const Text("Hapus Foto", style: TextStyle(color: Colors.red)),
              ),
            if (_videoPath != null)
              TextButton.icon(
                onPressed: () {
                  _videoController?.dispose();
                  _videoController = null;
                  setState(() => _videoPath = null);
                },
                icon: const Icon(Icons.delete_rounded, color: Colors.red),
                label: const Text("Hapus Video", style: TextStyle(color: Colors.red)),
              ),
          ],
        ),
      ],
    );
  }
}
