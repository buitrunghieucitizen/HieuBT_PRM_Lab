import 'package:flutter/material.dart';
import '../models/book.dart';
import 'book_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    List<Book> books = MockData.books;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Ứng dụng Đọc Sách'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: books.length,
        itemBuilder: (context, index) {
          Book currentBook = books[index];
          
          return Container(
            margin: const EdgeInsets.all(10),
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey),
              color: Colors.white,
            ),
            child: ListTile(
              leading: const Icon(
                Icons.book, 
                size: 50,
                color: Colors.blue,
              ),
              title: Text(
                currentBook.title,
                style: const TextStyle(
                  fontSize: 20, 
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text('Tác giả: ' + currentBook.author),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => BookDetailScreen(book: currentBook),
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
