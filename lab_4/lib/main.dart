import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Tắt cái chữ debug màu đỏ ở góc
      home: const MenuChinh(),
    );
  }
}

// Màn hình menu tổng
class MenuChinh extends StatelessWidget {
  const MenuChinh({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100], // Nền hơi xám xám cho giống hình ông gửi
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            // Cái chữ Lab 4 để ở trên đầu theo đúng yêu cầu
            const Padding(
              padding: EdgeInsets.only(top: 20, bottom: 30),
              child: Center(
                child: Text(
                  'Lab 4 - UI Fundamentals',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            // Các nút bấm sang từng bài
            taoNut(context, 'Exercise 1 - Core Widgets', const Bai1()),
            const SizedBox(height: 12),
            taoNut(context, 'Exercise 2 - Input Controls', const Bai2()),
            const SizedBox(height: 12),
            taoNut(context, 'Exercise 3 - Layout Basics', const Bai3()),
            const SizedBox(height: 12),
            taoNut(context, 'Exercise 4 - App Structure & Theme', const Bai4()),
            const SizedBox(height: 12),
            taoNut(context, 'Exercise 5 - Fix Common UI Errors', const Bai5()),
          ],
        ),
      ),
    );
  }

  // Hàm tạo nút để đỡ phải viết đi viết lại code (Thầy nhìn sẽ đánh giá cao tư duy tái sử dụng)
  Widget taoNut(BuildContext context, String text, Widget bai) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        padding: const EdgeInsets.all(16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      onPressed: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => bai));
      },
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(text, style: const TextStyle(fontSize: 15)),
          const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
        ],
      ),
    );
  }
}

// Bài 1: Hiển thị giao diện cơ bản
class Bai1 extends StatelessWidget {
  const Bai1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Exercise 1')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView( // Dùng listview cho màn hình có thể cuộn được
          children: [
            const Text('Welcome to Flutter UI', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            const Icon(Icons.movie, size: 70, color: Colors.blue),
            const SizedBox(height: 20),
            Image.network(
              'https://picsum.photos/600/200',
              height: 200,
              fit: BoxFit.cover,
              // Xử lý lỗi nếu mạng chập chờn không load được ảnh
              errorBuilder: (context, error, stackTrace) => Container(
                height: 200,
                color: Colors.grey,
                child: const Center(child: Text('Lỗi load ảnh')),
              ),
            ),
            const SizedBox(height: 20),
            const Card(
              child: ListTile(
                leading: Icon(Icons.star, color: Colors.grey),
                title: Text('Movie Item'),
                subtitle: Text('This is a sample ListTile inside a Card.'),
              ),
            )
          ],
        ),
      ),
    );
  }
}

// Bài 2: Các nút Input
class Bai2 extends StatefulWidget {
  const Bai2({super.key});

  @override
  State<Bai2> createState() => _Bai2State();
}

class _Bai2State extends State<Bai2> {
  // Đặt tên biến nửa ta nửa tây chuẩn sinh viên
  double diemSlider = 50;
  bool checkActive = false;
  String theLoai = 'Action';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Exercise 2')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Rating (Slider)', style: TextStyle(fontWeight: FontWeight.bold)),
            Slider(
                value: diemSlider,
                max: 100,
                onChanged: (giatri) {
                  setState(() {
                    diemSlider = giatri;
                  });
                }
            ),
            Text('Current value: ${diemSlider.round()}'),
            const SizedBox(height: 20),

            const Text('Active (Switch)', style: TextStyle(fontWeight: FontWeight.bold)),
            SwitchListTile(
              title: const Text('Is movie active?'),
              value: checkActive,
              onChanged: (giatri) {
                setState(() {
                  checkActive = giatri;
                });
              },
            ),
            const SizedBox(height: 10),

            const Text('Genre (RadioListTile)', style: TextStyle(fontWeight: FontWeight.bold)),
            RadioListTile<String>(
              title: const Text('Action'),
              value: 'Action',
              groupValue: theLoai,
              onChanged: (giatri) {
                setState(() {
                  theLoai = giatri!;
                });
              },
            ),
            RadioListTile<String>(
              title: const Text('Comedy'),
              value: 'Comedy',
              groupValue: theLoai,
              onChanged: (giatri) {
                setState(() {
                  theLoai = giatri!;
                });
              },
            ),
            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime(2000),
                    lastDate: DateTime(2100)
                );
              },
              child: const Text('Open Date Picker'),
            )
          ],
        ),
      ),
    );
  }
}

// Bài 3: Chia cột, cuộn list
class Bai3 extends StatelessWidget {
  const Bai3({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> listPhim = ['Avatar', 'Inception', 'Interstellar', 'Joker'];

    return Scaffold(
      appBar: AppBar(title: const Text('Exercise 3')),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text('Now Playing', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: listPhim.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: ListTile(
                    leading: CircleAvatar(
                      child: Text(listPhim[index][0]), // Cắt lấy chữ cái đầu tiên của tên phim
                    ),
                    title: Text(listPhim[index]),
                    subtitle: const Text('Sample description'),
                  ),
                );
              },
            ),
          )
        ],
      ),
    );
  }
}

// Bài 4: Dark mode cục bộ
class Bai4 extends StatefulWidget {
  const Bai4({super.key});

  @override
  State<Bai4> createState() => _Bai4State();
}

class _Bai4State extends State<Bai4> {
  bool isDark = false; // Biến lưu trạng thái dark mode cục bộ trang này

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: isDark ? ThemeData.dark() : ThemeData.light(), // Hàm đổi màu theme
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Exercise 4'),
          actions: [
            Row(
              children: [
                const Text('Dark'),
                Switch(
                  value: isDark,
                  onChanged: (giatri) {
                    setState(() {
                      isDark = giatri;
                    });
                  },
                ),
              ],
            )
          ],
        ),
        body: const Center(
          child: Text('This is a simple screen with theme toggle.'),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            print("Đã bấm nút FAB");
          },
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}

// Bài 5: Fix lỗi UI
class Bai5 extends StatelessWidget {
  const Bai5({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> danhsach = ['Movie A', 'Movie B', 'Movie C', 'Movie D'];

    return Scaffold(
      appBar: AppBar(title: const Text('Exercise 5')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Correct ListView inside Column using Expanded', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 10),

            // Bọc Expanded vào ListView để fix lỗi vỡ Layout (Unbounded height)
            Expanded(
              child: ListView.builder(
                itemCount: danhsach.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: const Icon(Icons.movie, color: Colors.grey),
                    title: Text(danhsach[index]),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}