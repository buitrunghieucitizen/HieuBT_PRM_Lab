//Exercise 1 – Product Model & Repository
// import 'dart:async';
//
// class Product {
//   final String id;
//   final String name;
//   final double price;
//
//   Product({required this.id, required this.name, required this.price});
//
//   @override
//   String toString() => 'Product(id: $id, name: $name, price: \$$price)';
// }
//
// class ProductRepository {
//   final List<Product> _products = [
//     Product(id: '1', name: 'Laptop Asus', price: 999.99),
//     Product(id: '2', name: 'iPhone 15', price: 799.99),
//   ];
//
//   final StreamController<Product> _liveAddedController = StreamController<Product>.broadcast();
//
//   Future<List<Product>> getAll() async {
//     await Future.delayed(Duration(seconds: 1));
//     return List.unmodifiable(_products);
//   }
//
//   Stream<Product> liveAdded() => _liveAddedController.stream;
//
//   void addProduct(Product product) {
//     _products.add(product);
//     _liveAddedController.add(product);
//   }
//
//   void dispose() {
//     _liveAddedController.close();
//   }
// }
//
// void main() async {
//   print('--- Bài 1: Product Model & Repository ---');
//   final repository = ProductRepository();
//
//   repository.liveAdded().listen((product) {
//     print('[Realtime Update] Sản phẩm mới: $product');
//   });
//
//   print('Đang tải danh sách sản phẩm...');
//   final initialProducts = await repository.getAll();
//   print('Danh sách ban đầu:\n${initialProducts.join('\n')}');
//
//   await Future.delayed(Duration(seconds: 2));
//   repository.addProduct(Product(id: '3', name: 'Bàn phím cơ', price: 49.99));
//
//   await Future.delayed(Duration(seconds: 1));
//   repository.addProduct(Product(id: '4', name: 'Chuột Logitech', price: 29.99));
//
//   repository.dispose();
// }
//Exercise 2:  User Repository with JSON
// import 'dart:convert';
//
// class User {
//   final String name;
//   final String email;
//
//   User({required this.name, required this.email});
//
//   factory User.fromJson(Map<String, dynamic> json) {
//     return User(
//       name: json['name'] as String,
//       email: json['email'] as String,
//     );
//   }
//
//   @override
//   String toString() => 'User(name: $name, email: $email)';
// }
//
// class UserRepository {
//   Future<List<User>> fetchUsersFromApi() async {
//     final String mockJsonString = '''
//     [
//       {"name": "Nguyen Van A", "email": "vana@gmail.com"},
//       {"name": "Tran Thi B", "email": "thib@gmail.com"},
//       {"name": "Le Van C", "email": "vanc@gmail.com"}
//     ]
//     ''';
//
//     await Future.delayed(Duration(seconds: 1));
//     final List<dynamic> decodedData = jsonDecode(mockJsonString);
//     return decodedData.map((jsonItem) => User.fromJson(jsonItem)).toList();
//   }
// }
//
// void main() async {
//   print('\n--- Bài 2: User Repository với JSON ---');
//   final userRepo = UserRepository();
//
//   print('Đang lấy dữ liệu người dùng từ API...');
//   try {
//     List<User> users = await userRepo.fetchUsersFromApi();
//     print('Đã parse thành công ${users.length} người dùng:');
//     for (var user in users) {
//       print('- ${user.name} (${user.email})');
//     }
//   } catch (e) {
//     print('Có lỗi xảy ra: $e');
//   }
// }

//Exercise 3 – Async + Microtask Debugging
//import 'dart:async';
//
// void main() {
//   print('\n--- Bài 3: Async + Microtask Debugging ---');
//
//   print('1. Main xuất phát (Đồng bộ - Chạy ngay lập tức)');
//
//   Future(() {
//     print('4. Callback của Future 1 (Event Queue)');
//   });
//
//   scheduleMicrotask(() {
//     print('3. Callback của Microtask 1 (Microtask Queue)');
//   });
//
//   Future(() {
//     print('5. Callback của Future 2 (Event Queue)');
//   });
//
//   scheduleMicrotask(() {
//     print('3.5. Callback của Microtask 2 (Microtask Queue)');
//   });
//
//   print('2. Main kết thúc (Đồng bộ - Chạy xong phần chính)');
// }

//Exercise 4 – Stream Transformation
// void main() async {
//   print('\n--- Bài 4: Stream Transformation ---');
//
//   final Stream<int> numberStream = Stream.fromIterable([1, 2, 3, 4, 5]);
//
//   final Stream<int> transformedStream = numberStream
//       .map((number) => number * number)
//       .where((square) => square % 2 == 0);
//
//   print('Bắt đầu lắng nghe dòng dữ liệu đã lọc:');
//   await for (final value in transformedStream) {
//     print('Giá trị nhận được: $value');
//   }
}
//Exercise 5 – Factory Constructors & Cache
class Settings {
String theme = 'light';
static Settings? _instance;

Settings._internal() {
print('-> Hàm khởi tạo private được gọi!');
}

factory Settings() {
_instance ??= Settings._internal();
return _instance!;
}
}

void main() {
print('\n--- Bài 5: Factory Constructors & Cache ---');

print('Khởi tạo instance A:');
var a = Settings();
a.theme = 'dark';

print('\nKhởi tạo instance B:');
var b = Settings();

print('\nKiểm tra giá trị theme của instance B: ${b.theme}');

bool isIdentical = identical(a, b);
print('\nKết quả identical(a, b) -> $isIdentical');
}