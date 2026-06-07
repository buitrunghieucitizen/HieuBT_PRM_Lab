import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lab 5 - Navigation',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.grey[50],
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          foregroundColor: Colors.black, // Màu chữ AppBar
        ),
      ),
      home: const ManHinhChinh(),
    );
  }
}

// ==========================================
// 1. DATA MODEL (Khai báo cấu trúc dữ liệu Phim)
// ==========================================
class Phim {
  final String tenPhim;
  final String diemVaTheLoai;
  final List<String> theLoaiChiTiet;
  final String anhNen;
  final String moTa;
  final List<String> danhSachTrailer;

  Phim({
    required this.tenPhim,
    required this.diemVaTheLoai,
    required this.theLoaiChiTiet,
    required this.anhNen,
    required this.moTa,
    required this.danhSachTrailer,
  });
}

// Dữ liệu mẫu (Static sample data)
final List<Phim> dsPhim = [
  Phim(
    tenPhim: 'Dune: Part Two',
    diemVaTheLoai: '⭐ 8.6 • Sci-Fi, Adventure, Drama',
    theLoaiChiTiet: ['Sci-Fi', 'Adventure', 'Drama'],
    anhNen: 'https://picsum.photos/seed/dune/600/400', // Dùng ảnh test
    moTa: 'Paul Atreides unites with Chani and the Fremen while seeking revenge against the conspirators who destroyed his family.',
    danhSachTrailer: ['Official Trailer #1', 'IMAX Sneak Peek'],
  ),
  Phim(
    tenPhim: 'Deadpool & Wolverine',
    diemVaTheLoai: '⭐ 8.3 • Action, Comedy',
    theLoaiChiTiet: ['Action', 'Comedy'],
    anhNen: 'https://picsum.photos/seed/deadpool/600/400',
    moTa: 'The multiverse gets messy when Wade Wilson teams up with Wolverine for a not-so-family-friendly mission.',
    danhSachTrailer: ['Red Band Trailer', 'Behind the Scenes'],
  ),
];

// ==========================================
// 2. HOME SCREEN (Màn hình danh sách phim)
// ==========================================
class ManHinhChinh extends StatelessWidget {
  const ManHinhChinh({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Movies', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        centerTitle: false,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: dsPhim.length,
        itemBuilder: (context, index) {
          final phim = dsPhim[index];
          return Card(
            color: Colors.white,
            elevation: 1,
            margin: const EdgeInsets.only(bottom: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              contentPadding: const EdgeInsets.all(12),
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  phim.anhNen,
                  width: 80,
                  height: 120,
                  fit: BoxFit.cover,
                  errorBuilder: (c, e, s) => Container(width: 80, color: Colors.grey),
                ),
              ),
              title: Text(phim.tenPhim, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: Text(phim.diemVaTheLoai),
              ),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                // Chuyển trang và truyền object Phim sang màn Detail
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ManHinhChiTiet(phimDuocChon: phim),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

// ==========================================
// 3. MOVIE DETAIL SCREEN (Màn hình chi tiết)
// ==========================================
class ManHinhChiTiet extends StatefulWidget {
  final Phim phimDuocChon; // Biến hứng dữ liệu được truyền sang

  const ManHinhChiTiet({super.key, required this.phimDuocChon});

  @override
  State<ManHinhChiTiet> createState() => _ManHinhChiTietState();
}

class _ManHinhChiTietState extends State<ManHinhChiTiet> {
  bool isFavorite = false; // Biến quản lý trạng thái thả tim (Tính năng nâng cao lấy điểm)

  @override
  Widget build(BuildContext context) {
    final phim = widget.phimDuocChon;

    return Scaffold(
      backgroundColor: Colors.white,
      // Cho AppBar đè lên trên ảnh nền
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(phim.tenPhim, style: const TextStyle(color: Colors.white)),
        iconTheme: const IconThemeData(color: Colors.white), // Đổi nút back thành màu trắng
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- HEADER: Ảnh Banner + Gradient + Chữ ---
            Stack(
              alignment: Alignment.bottomLeft,
              children: [
                Image.network(
                  phim.anhNen,
                  width: double.infinity,
                  height: 250,
                  fit: BoxFit.cover,
                  errorBuilder: (c, e, s) => Container(height: 250, color: Colors.grey),
                ),
                // Lớp gradient đen mờ đè lên dưới đáy ảnh để chữ nổi lên
                Container(
                  height: 100,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [Colors.black.withOpacity(0.8), Colors.transparent],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(
                    phim.tenPhim,
                    style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                )
              ],
            ),

            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // --- THỂ LOẠI (Chips) ---
                  Wrap(
                    spacing: 8,
                    children: phim.theLoaiChiTiet.map((theLoai) {
                      return Chip(
                        label: Text(theLoai, style: const TextStyle(fontSize: 12)),
                        backgroundColor: Colors.white,
                        side: BorderSide(color: Colors.grey.shade300),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 16),

                  // --- MÔ TẢ PHIM ---
                  Text(phim.moTa, style: const TextStyle(fontSize: 15, height: 1.4)),
                  const SizedBox(height: 24),

                  // --- 3 NÚT TƯƠNG TÁC ---
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      // Nút thả tim có thay đổi trạng thái (setState)
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            isFavorite = !isFavorite;
                          });
                        },
                        child: Column(
                          children: [
                            Icon(isFavorite ? Icons.favorite : Icons.favorite_border, color: isFavorite ? Colors.red : Colors.grey[700]),
                            const SizedBox(height: 4),
                            const Text('Favorite'),
                          ],
                        ),
                      ),
                      Column(
                        children: [
                          Icon(Icons.star, color: Colors.grey[700]),
                          const SizedBox(height: 4),
                          const Text('Rate'),
                        ],
                      ),
                      Column(
                        children: [
                          Icon(Icons.share, color: Colors.grey[700]),
                          const SizedBox(height: 4),
                          const Text('Share'),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // --- TRAILERS ---
                  const Text('Trailers', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  // Dùng shrinkWrap để ListView con không bị lỗi vô hạn chiều cao khi lồng trong SingleChildScrollView
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: phim.danhSachTrailer.length,
                    separatorBuilder: (context, index) => const Divider(),
                    itemBuilder: (context, index) {
                      return ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: const Icon(Icons.play_circle_fill, color: Colors.black54, size: 30),
                        title: Text(phim.danhSachTrailer[index]),
                      );
                    },
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}