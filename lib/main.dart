import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Perpustakaan Digital',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.brown),
        useMaterial3: true,
      ),
      home: const LibraryPage(),
    );
  }
}

class LibraryPage extends StatelessWidget {
  const LibraryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.brown.shade700,
        title: const Row(
          children: [
            Icon(Icons.local_library, color: Colors.white),
            SizedBox(width: 10),
            Text(
              'Perpustakaan Digital UTB',
              style: TextStyle(color: Colors.white),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero Image
            Stack(
              children: [
                Image.asset(
                  'assets/images/Logoutb.png',
                  width: double.infinity,
                  height: 250,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      width: double.infinity,
                      height: 250,
                      color: Colors.brown.shade100,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.library_books, size: 80, color: Colors.brown.shade300),
                          const SizedBox(height: 10),
                          Text(
                            'Perpustakaan Utama',
                            style: TextStyle(fontSize: 24, color: Colors.brown.shade700),
                          ),
                        ],
                      ),
                    );
                  },
                ),
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        colors: [
                          Colors.black.withOpacity(0.8),
                          Colors.transparent,
                        ],
                      ),
                    ),
                    padding: const EdgeInsets.all(20),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Selamat Datang di',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                          ),
                        ),
                        Text(
                          'Perpustakaan Digital',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'Universitas Teknologi Bandung',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            // Quick Stats
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildStatCard(Icons.book, '50,000+', 'Koleksi Buku'),
                  _buildStatCard(Icons.people, '5,000+', 'Anggota'),
                  _buildStatCard(Icons.menu_book, '1,000+', 'E-Books'),
                ],
              ),
            ),

            // Kategori Buku dengan Gambar
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Kategori Buku',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 200,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        _buildCategoryCard(
                          'assets/images/fiksi.jpeg',
                          'Fiksi',
                          '2,500 Buku',
                        ),
                        _buildCategoryCard(
                          'assets/images/teknologi.jpeg',
                          'Teknologi',
                          '3,200 Buku',
                        ),
                        _buildCategoryCard(
                          'assets/images/sains.jpeg',
                          'Sains',
                          '1,800 Buku',
                        ),
                        _buildCategoryCard(
                          'assets/images/histori.jpeg',
                          'Sejarah',
                          '1,500 Buku',
                        ),
                        _buildCategoryCard(
                          'assets/images/seni.jpeg',
                          'Seni',
                          '900 Buku',
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Buku Populer Grid
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Buku Populer',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 2,
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 16,
                    childAspectRatio: 0.7,
                    children: [
                      _buildBookCard('assets/images/book1.jpeg', 'Pemrograman Flutter', 'John Doe'),
                      _buildBookCard('assets/images/book2.jpeg', 'Database Design', 'Jane Smith'),
                      _buildBookCard('assets/images/book3.jpeg', 'Web Development', 'Bob Johnson'),
                      _buildBookCard('assets/images/book4.jpeg', 'Mobile Apps', 'Alice Brown'),
                    ],
                  ),
                ],
              ),
            ),

            // Fasilitas Perpustakaan
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Fasilitas Perpustakaan',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildFacilityCard(
                    'assets/images/readingroom.jpeg',
                    'Ruang Baca',
                    'Ruang baca yang nyaman dengan AC dan pencahayaan yang baik',
                  ),
                  const SizedBox(height: 12),
                  _buildFacilityCard(
                    'assets/images/labkom.jpeg',
                    'Laboratorium Komputer',
                    'Akses internet gratis dan komputer untuk penelitian',
                  ),
                  const SizedBox(height: 12),
                  _buildFacilityCard(
                    'assets/images/diskusi.jpeg',
                    'Ruang Diskusi',
                    'Ruang diskusi kelompok dengan kapasitas 6-10 orang',
                  ),
                ],
              ),
            ),

            // Gallery Perpustakaan
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Galeri Perpustakaan',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 150,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        _buildGalleryImage('assets/images/galeri1.jpeg'),
                        _buildGalleryImage('assets/images/galeri2.jpeg'),
                        _buildGalleryImage('assets/images/galeri3.jpeg'),
                        _buildGalleryImage('assets/images/galeri4.jpeg'),
                        _buildGalleryImage('assets/images/galeri5.jpeg'),
                        _buildGalleryImage('assets/images/galleri6.jpeg'),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Footer
            Container(
              width: double.infinity,
              color: Colors.brown.shade700,
              padding: const EdgeInsets.all(20),
              child: const Column(
                children: [
                  Icon(Icons.local_library, color: Colors.white, size: 40),
                  SizedBox(height: 10),
                  Text(
                    'Perpustakaan Digital UTB',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    'Buka: Senin - Jumat (08:00 - 20:00)',
                    style: TextStyle(color: Colors.white70),
                  ),
                  Text(
                    'Sabtu (08:00 - 16:00)',
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        backgroundColor: Colors.brown.shade700,
        icon: const Icon(Icons.search, color: Colors.white),
        label: const Text('Cari Buku', style: TextStyle(color: Colors.white)),
      ),
    );
  }

  Widget _buildStatCard(IconData icon, String value, String label) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.brown.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.brown.shade200),
      ),
      child: Column(
        children: [
          Icon(icon, color: Colors.brown.shade700, size: 30),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.brown.shade900,
            ),
          ),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: Colors.brown.shade600,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryCard(String imagePath, String title, String subtitle) {
    return Container(
      width: 160,
      margin: const EdgeInsets.only(right: 12),
      child: Card(
        elevation: 4,
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(
              imagePath,
              height: 120,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 120,
                  color: Colors.brown.shade100,
                  child: Icon(Icons.category, size: 50, color: Colors.brown.shade300),
                );
              },
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade600,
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

  Widget _buildBookCard(String imagePath, String title, String author) {
    return Card(
      elevation: 4,
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Image.asset(
              imagePath,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: Colors.brown.shade100,
                  child: Icon(Icons.book, size: 60, color: Colors.brown.shade300),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  author,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFacilityCard(String imagePath, String title, String description) {
    return Card(
      elevation: 3,
      child: Row(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(4),
              bottomLeft: Radius.circular(4),
            ),
            child: Image.asset(
              imagePath,
              width: 120,
              height: 100,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: 120,
                  height: 100,
                  color: Colors.brown.shade100,
                  child: Icon(Icons.meeting_room, size: 40, color: Colors.brown.shade300),
                );
              },
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    description,
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey.shade700,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGalleryImage(String imagePath) {
    return Container(
      width: 200,
      margin: const EdgeInsets.only(right: 12),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Image.asset(
          imagePath,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              color: Colors.brown.shade100,
              child: Icon(Icons.image, size: 50, color: Colors.brown.shade300),
            );
          },
        ),
      ),
    );
  }
}