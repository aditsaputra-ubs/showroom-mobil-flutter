import 'package:flutter/material.dart';
import '../theme.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("SHOWROOM DITS MOTOR")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildBanner(),
          const SizedBox(height: 24),
          Text("Cabang Kami", style: _sectionTitle),
          const SizedBox(height: 12),
          _buildBranchCard(
            name: "Cabang Pertama",
            address:
                "Menara Standard Chartered, RT.4/RW.4, Karet Semanggi, Kecamatan Setiabudi, Kota Jakarta Selatan, Daerah Khusus Ibukota Jakarta 12930",
            imageUrl:
                'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQcoZVJKsvI2uqbzcGIbHjB5ejQwVE7IZuB1A&s',
          ),
          const SizedBox(height: 12),
          _buildBranchCard(
            name: "Cabang Kedua",
            address:
                "Jalan Sultan Agung No.153 A, Kecamatan Medan Satria, Kota Bekasi, Jawa Barat 17132",
            imageUrl:
                'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSxvafObI5yTUEXB_2_Rz05xhLYPsDH6JlpDA&s',
          ),
        ],
      ),
    );
  }

  TextStyle get _sectionTitle => const TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
    color: AppTheme.primaryDark,
  );

  Widget _buildBanner() {
    return Container(
      height: 200,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        image: const DecorationImage(
          image: NetworkImage(
            'https://i0.wp.com/rpmsuper.com/wp-content/uploads/2017/10/showroom-mobil-bekas-1-700x350.jpg'),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
            colors: [
              AppTheme.primaryDark.withValues(alpha: 0.85),
              Colors.transparent,
            ],
          ),
        ),
        alignment: Alignment.bottomCenter,
        padding: const EdgeInsets.all(20),
        child: const Text(
          "JUAL BELI MOBIL ANDA\nDENGAN HARGA YANG MANTAP!!!",
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
            height: 1.3,
          ),
        ),
      ),
    );
  }

  Widget _buildBranchCard({
    required String name,
    required String address,
    required String imageUrl,
  }) {
    return Container(
      decoration: AppTheme.cardDecoration,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: SizedBox(
                width: 110,
                height: 110,
                child: Image.network(
                  imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => Container(
                    color: Colors.grey[200],
                    child: const Icon(Icons.store, color: Colors.grey),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.store_rounded, color: AppTheme.primary, size: 20),
                      const SizedBox(width: 6),
                      Text(name, style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.primaryDark,
                      )),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    address,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 13, color: Colors.grey[600], height: 1.4),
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
