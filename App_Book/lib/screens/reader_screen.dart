import 'package:flutter/material.dart';
import '../models/book.dart';
import '../services/bookmark_service.dart';

class ReaderScreen extends StatefulWidget {
  final Book book;
  final Chapter chapter;

  const ReaderScreen({
    super.key,
    required this.book,
    required this.chapter,
  });

  @override
  State<ReaderScreen> createState() => _ReaderScreenState();
}

class _ReaderScreenState extends State<ReaderScreen> {
  bool isBookmarked = false;

  @override
  void initState() {
    super.initState();
    _checkBookmark();
  }

  void _checkBookmark() async {
    String? bookmarkedId = await BookmarkService.getBookmark(widget.book.id);
    if (bookmarkedId == widget.chapter.id) {
      setState(() {
        isBookmarked = true;
      });
    }
  }

  void _clickBookmarkButton() async {
    if (isBookmarked == true) {
      // Đang có bookmark thì xóa đi
      await BookmarkService.removeBookmark(widget.book.id);
      setState(() {
        isBookmarked = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Đã bỏ đánh dấu chương này')),
      );
    } else {
      // Chưa có bookmark thì thêm vào
      await BookmarkService.saveBookmark(widget.book.id, widget.chapter.id);
      setState(() {
        isBookmarked = true;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Đã đánh dấu chương này để đọc tiếp')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.chapter.title),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: isBookmarked == true
                ? const Icon(Icons.bookmark, color: Colors.yellow)
                : const Icon(Icons.bookmark_border),
            onPressed: () {
              _clickBookmarkButton();
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.all(20),
          child: Text(
            widget.chapter.content,
            style: const TextStyle(
              fontSize: 20, // Chữ to dễ đọc
              color: Colors.black87,
            ),
          ),
        ),
      ),
    );
  }
}
