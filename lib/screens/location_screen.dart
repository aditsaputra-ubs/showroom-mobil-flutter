import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../theme.dart';

class LocationScreen extends StatefulWidget {
  const LocationScreen({super.key});

  @override
  State<LocationScreen> createState() => _LocationScreenState();
}

class _LocationScreenState extends State<LocationScreen> {
  final _mapController = MapController();

  static const _cabang1 = LatLng(-6.2242, 106.8190);
  static const _cabang2 = LatLng(-6.2172, 106.9980);

  void _goToLocation(LatLng point, String nama, String alamat) {
    _mapController.move(point, 16);
    _showInfo(context, nama, alamat);
  }

  @override
  void dispose() {
    _mapController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("LOKASI SHOWROOM")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildMap(),
          const SizedBox(height: 16),
          GestureDetector(
            onTap: () => _goToLocation(
              _cabang1,
              "Cabang Pertama",
              "Menara Standard Chartered, RT.4/RW.4, Karet Semanggi, Kecamatan Setiabudi, Kota Jakarta Selatan, Daerah Khusus Ibukota Jakarta 12930",
            ),
            child: _buildInfoCard(
              icon: Icons.store_rounded,
              nama: "Cabang Pertama",
              alamat:
                  "Menara Standard Chartered, RT.4/RW.4, Karet Semanggi, Kecamatan Setiabudi, Kota Jakarta Selatan, Daerah Khusus Ibukota Jakarta 12930",
            ),
          ),
          const SizedBox(height: 12),
          GestureDetector(
            onTap: () => _goToLocation(
              _cabang2,
              "Cabang Kedua",
              "Jalan Sultan Agung No.153 A, Kecamatan Medan Satria, Kota Bekasi, Jawa Barat 17132",
            ),
            child: _buildInfoCard(
              icon: Icons.store_rounded,
              nama: "Cabang Kedua",
              alamat:
                  "Jalan Sultan Agung No.153 A, Kecamatan Medan Satria, Kota Bekasi, Jawa Barat 17132",
            ),
          ),
        ],
      ),
    );
  }

  void _showInfo(BuildContext context, String nama, String alamat) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40, height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppTheme.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(Icons.location_on_rounded, color: AppTheme.primary, size: 28),
                  ),
                  const SizedBox(width: 14),
                  Text(nama, style: const TextStyle(
                    fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.primaryDark)),
                ],
              ),
              const SizedBox(height: 16),
              Text(alamat, style: TextStyle(fontSize: 14, color: Colors.grey[600], height: 1.5)),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Alamat $nama telah disalin")),
                    );
                  },
                  icon: const Icon(Icons.copy_rounded),
                  label: const Text("Salin Alamat"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMap() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: SizedBox(
        height: 280,
        child: FlutterMap(
          mapController: _mapController,
          options: const MapOptions(
            initialCenter: LatLng(-6.2200, 106.9000),
            initialZoom: 12,
          ),
          children: [
            TileLayer(
              urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
              userAgentPackageName: 'com.example.flutter_navigation',
            ),
            MarkerLayer(
              markers: [
                Marker(
                  point: _cabang1, width: 40, height: 40,
                  child: GestureDetector(
                    onTap: () => _goToLocation(_cabang1, "Cabang Pertama",
                        "Menara Standard Chartered, RT.4/RW.4, Karet Semanggi, Kecamatan Setiabudi, Kota Jakarta Selatan, Daerah Khusus Ibukota Jakarta 12930"),
                    child: const Icon(Icons.location_on_rounded, color: AppTheme.primary, size: 40),
                  ),
                ),
                Marker(
                  point: _cabang2, width: 40, height: 40,
                  child: GestureDetector(
                    onTap: () => _goToLocation(_cabang2, "Cabang Kedua",
                        "Jalan Sultan Agung No.153 A, Kecamatan Medan Satria, Kota Bekasi, Jawa Barat 17132"),
                    child: const Icon(Icons.location_on_rounded, color: AppTheme.primary, size: 40),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard({
    required IconData icon,
    required String nama,
    required String alamat,
  }) {
    return Container(
      decoration: AppTheme.cardDecoration,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppTheme.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: AppTheme.primary, size: 28),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(nama, style: const TextStyle(
                    fontSize: 17, fontWeight: FontWeight.w700, color: AppTheme.primaryDark)),
                  const SizedBox(height: 8),
                  Text(alamat, style: TextStyle(
                    fontSize: 13, color: Colors.grey[600], height: 1.5)),
                  const SizedBox(height: 14),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Alamat $nama telah disalin")),
                        );
                      },
                      icon: const Icon(Icons.copy_rounded, size: 16),
                      label: const Text("Salin Alamat"),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppTheme.primary,
                        side: const BorderSide(color: AppTheme.primary),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        padding: const EdgeInsets.symmetric(vertical: 10),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
