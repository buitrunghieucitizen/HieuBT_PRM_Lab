import 'package:flutter/material.dart';
import '../models/book.dart';
import '../services/bookmark_service.dart';
import 'reader_screen.dart';

class BookDetailScreen extends StatefulWidget {
  final Book book;

  const BookDetailScreen({super.key, required this.book});

  @override
  State<BookDetailScreen> createState() => _BookDetailScreenState();
}

class _BookDetailScreenState extends State<BookDetailScreen> {
  String? bookmarkedChapterId;

  @override
  void initState() {
    super.initState();
    _loadBookmark();
  }


  void _loadBookmark() async {
    String? chapterId = await BookmarkService.getBookmark(widget.book.id);
    setState(() {
      bookmarkedChapterId = chapterId;
    });
  }


  void _navigateToReader(Chapter chapter) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ReaderScreen(
          book: widget.book,
          chapter: chapter,
        ),
      ),
    );
    // Tải lại bookmark sau khi đọc xong quay ra
    _loadBookmark();
  }


  void _resumeReading() {
    if (bookmarkedChapterId != null) {
      // Tìm chương có id trùng với bookmark
      for (int i = 0; i < widget.book.chapters.length; i++) {
        if (widget.book.chapters[i].id == bookmarkedChapterId) {
          _navigateToReader(widget.book.chapters[i]);
          break;
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.book.title),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            color: Colors.blue[50],
            child: Row(
              children: [
                const Icon(Icons.menu_book, size: 80, color: Colors.blue),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.book.title,
                        style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Tác giả: ' + widget.book.author,
                        style: const TextStyle(fontSize: 18),
                      ),
                      const SizedBox(height: 10),
                      if (bookmarkedChapterId != null)
                        ElevatedButton(
                          onPressed: _resumeReading,
                          style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                          child: const Text('Đọc tiếp', style: TextStyle(color: Colors.white)),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 10),
          const Text(
            'Mục lục',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),


          Expanded(
            child: ListView.builder(
              itemCount: widget.book.chapters.length,
              itemBuilder: (context, index) {
                Chapter chapter = widget.book.chapters[index];
                

                bool isBookmarked = false;
                if (chapter.id == bookmarkedChapterId) {
                  isBookmarked = true;
                }

                return Container(
                  decoration: const BoxDecoration(
                    border: Border(bottom: BorderSide(color: Colors.grey)),
                  ),
                  child: ListTile(
                    leading: Text(
                      '${index + 1}',
                      style: const TextStyle(fontSize: 20),
                    ),
                    title: Text(
                      chapter.title,
                      style: const TextStyle(fontSize: 18),
                    ),
                    trailing: isBookmarked
                        ? const Icon(Icons.bookmark, color: Colors.red)
                        : const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      _navigateToReader(chapter);
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
