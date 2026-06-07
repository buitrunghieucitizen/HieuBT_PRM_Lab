import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lab 6 - Responsive UI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.grey[50],
      ),
      home: const ManHinhTimKiemPhim(),
    );
  }
}

// ==========================================
// 1. DATA MODEL (Khai báo cấu trúc dữ liệu Phim)
// ==========================================
class Phim {
  final String title;
  final int year;
  final List<String> genres;
  final String posterUrl;
  final double rating;

  Phim({
    required this.title,
    required this.year,
    required this.genres,
    required this.posterUrl,
    required this.rating,
  });
}

// Dữ liệu mẫu (Static sample data)
final List<Phim> tatCaPhim = [
  Phim(title: 'Avatar', year: 2009, genres: ['Action', 'Sci-Fi'], rating: 7.8, posterUrl: 'https://picsum.photos/seed/avatar/200/300'),
  Phim(title: 'Inception', year: 2010, genres: ['Action', 'Sci-Fi', 'Thriller'], rating: 8.8, posterUrl: 'https://picsum.photos/seed/inception/200/300'),
  Phim(title: 'The Hangover', year: 2009, genres: ['Comedy'], rating: 7.7, posterUrl: 'https://picsum.photos/seed/hangover/200/300'),
  Phim(title: 'Joker', year: 2019, genres: ['Drama', 'Thriller'], rating: 8.4, posterUrl: 'https://picsum.photos/seed/joker/200/300'),
  Phim(title: 'Deadpool', year: 2016, genres: ['Action', 'Comedy'], rating: 8.0, posterUrl: 'https://picsum.photos/seed/deadpool/200/300'),
  Phim(title: 'Titanic', year: 1997, genres: ['Drama', 'Romance'], rating: 7.9, posterUrl: 'https://picsum.photos/seed/titanic/200/300'),
];

// Danh sách các thể loại có sẵn để hiển thị ra Chip
final List<String> danhSachTheLoai = ['Action', 'Sci-Fi', 'Comedy', 'Drama', 'Thriller', 'Romance'];

// ==========================================
// 2. MÀN HÌNH TÌM KIẾM PHIM (Responsive Screen)
// ==========================================
class ManHinhTimKiemPhim extends StatefulWidget {
  const ManHinhTimKiemPhim({super.key});

  @override
  State<ManHinhTimKiemPhim> createState() => _ManHinhTimKiemPhimState();
}

class _ManHinhTimKiemPhimState extends State<ManHinhTimKiemPhim> {
  // Các biến lưu trạng thái lọc và sắp xếp
  String tuKhoaTimKiem = '';
  Set<String> theLoaiDuocChon = {};
  String kieuSapXep = 'A-Z'; // Mặc định sắp xếp A-Z

  // Hàm xử lý Logic Lọc và Sắp xếp phim
  List<Phim> get danhSachPhimHienThi {
    // Bước 1: Lọc theo Từ khóa và Thể loại
    List<Phim> ketQua = tatCaPhim.where((phim) {
      // Chuyển về chữ thường để tìm kiếm không phân biệt hoa thường
      bool trungTuKhoa = phim.title.toLowerCase().contains(tuKhoaTimKiem.toLowerCase());

      // Nếu danh sách chọn rỗng -> Lấy hết. Nếu có -> Phim phải chứa ít nhất 1 thể loại được chọn
      bool trungTheLoai = theLoaiDuocChon.isEmpty || phim.genres.any((g) => theLoaiDuocChon.contains(g));

      return trungTuKhoa && trungTheLoai;
    }).toList();

    // Bước 2: Sắp xếp
    if (kieuSapXep == 'A-Z') {
      ketQua.sort((a, b) => a.title.compareTo(b.title));
    } else if (kieuSapXep == 'Z-A') {
      ketQua.sort((a, b) => b.title.compareTo(a.title));
    } else if (kieuSapXep == 'Year') {
      ketQua.sort((a, b) => b.year.compareTo(a.year)); // Phim mới nhất xếp trước
    } else if (kieuSapXep == 'Rating') {
      ketQua.sort((a, b) => b.rating.compareTo(a.rating)); // Điểm cao xếp trước
    }

    return ketQua;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // --- TIÊU ĐỀ ---
              const Text(
                'Find a Movie',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),

              // --- THANH TÌM KIẾM ---
              TextField(
                // Buộc TextField cập nhật lại nội dung khi bấm Clear filter
                controller: TextEditingController.fromValue(
                  TextEditingValue(
                    text: tuKhoaTimKiem,
                    selection: TextSelection.collapsed(offset: tuKhoaTimKiem.length),
                  ),
                ),
                decoration: InputDecoration(
                  hintText: 'Search movie title...',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(vertical: 0),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide.none,
                  ),
                ),
                onChanged: (giatri) {
                  setState(() {
                    tuKhoaTimKiem = giatri; // Cập nhật lại UI khi gõ
                  });
                },
              ),
              const SizedBox(height: 16),

              // --- CHỌN THỂ LOẠI (Wrap Chips) ---
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const Text('Genres ', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      if (theLoaiDuocChon.isNotEmpty)
                        // Bonus: Badge hiển thị số lượng thể loại đã chọn
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(color: Colors.blue, borderRadius: BorderRadius.circular(12)),
                          child: Text('${theLoaiDuocChon.length}', style: const TextStyle(color: Colors.white, fontSize: 12)),
                        ),
                    ],
                  ),
                  if (theLoaiDuocChon.isNotEmpty || tuKhoaTimKiem.isNotEmpty)
                    // Bonus: Nút Xóa bộ lọc (Clear filters)
                    TextButton(
                      onPressed: () {
                        setState(() {
                          theLoaiDuocChon.clear();
                          tuKhoaTimKiem = '';
                        });
                      },
                      child: const Text('Clear filters', style: TextStyle(color: Colors.red)),
                    )
                ],
              ),
              Wrap(
                spacing: 8.0,
                runSpacing: 4.0, // Khoảng cách giữa các hàng khi bị rớt dòng
                children: danhSachTheLoai.map((theLoai) {
                  final isSelected = theLoaiDuocChon.contains(theLoai);
                  return FilterChip(
                    label: Text(theLoai),
                    selected: isSelected,
                    selectedColor: Colors.blue[100],
                    checkmarkColor: Colors.blue,
                    onSelected: (bool selected) {
                      setState(() {
                        if (selected) {
                          theLoaiDuocChon.add(theLoai);
                        } else {
                          theLoaiDuocChon.remove(theLoai);
                        }
                      });
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: 16),

              // --- THANH SẮP XẾP ---
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Results: ${danhSachPhimHienThi.length}', style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),
                  Row(
                    children: [
                      const Text('Sort by: '),
                      DropdownButton<String>(
                        value: kieuSapXep,
                        items: <String>['A-Z', 'Z-A', 'Year', 'Rating'].map((String value) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child: Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
                          );
                        }).toList(),
                        onChanged: (String? newValue) {
                          setState(() {
                            kieuSapXep = newValue!;
                          });
                        },
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 8),

              // --- DANH SÁCH PHIM (Responsive LayoutBuilder) ---
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final dsPhim = danhSachPhimHienThi;

                    if (dsPhim.isEmpty) {
                      return const Center(child: Text('No movies found.'));
                    }

                    // BREAKPOINT: Nếu màn hình rộng >= 800px (Tablet/Web) thì chia 2 cột
                    if (constraints.maxWidth >= 800) {
                      return GridView.builder(
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2, // 2 cột
                          childAspectRatio: 3, // Chỉnh tỷ lệ khung hình cho Card Grid
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                        ),
                        itemCount: dsPhim.length,
                        itemBuilder: (context, index) => _buildMovieCard(dsPhim[index]),
                      );
                    }
                    // Màn hình nhỏ (< 800px - Điện thoại) thì hiện ListView 1 cột
                    else {
                      return ListView.builder(
                        itemCount: dsPhim.length,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 12.0),
                            child: _buildMovieCard(dsPhim[index]),
                          );
                        },
                      );
                    }
                  },
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  // Hàm phụ: Dựng khung Card phim dùng chung cho cả GridView và ListView
  Widget _buildMovieCard(Phim phim) {
    // Dùng LayoutBuilder bọc cái Card để lấy chiều rộng (Bonus requirement)
    return LayoutBuilder(
      builder: (context, constraints) {
        // Nếu item hẹp (trên phone) thì ảnh bé (80), nếu rộng thì ảnh bự hơn (120)
        double posterWidth = constraints.maxWidth < 300 ? 80 : 120; 

        return Card(
          elevation: 1,
          color: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          // Bọc Row trong SizedBox hoặc IntrinsicHeight để sửa lỗi infinity height của ListView
          child: SizedBox(
            height: 140, // Cố định chiều cao
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.only(topLeft: Radius.circular(12), bottomLeft: Radius.circular(12)),
                  child: Image.network(
                    phim.posterUrl,
                    width: posterWidth,
                    height: double.infinity, // Giờ dùng được vì Card đã bị ép cao 140px
                    fit: BoxFit.cover,
                    errorBuilder: (c, e, s) => Container(width: posterWidth, color: Colors.grey[300]),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          phim.title, 
                          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Text('Year: ${phim.year}  •  ⭐ ${phim.rating}'),
                        const SizedBox(height: 6),
                        Text(
                          phim.genres.join(', '), // Ghép mảng thể loại thành chuỗi
                          style: const TextStyle(color: Colors.blue, fontSize: 13),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      }
    );
  }
}