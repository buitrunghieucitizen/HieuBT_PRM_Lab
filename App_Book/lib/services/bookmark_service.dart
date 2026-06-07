import 'package:shared_preferences/shared_preferences.dart';

class BookmarkService {
  static const String _bookmarkPrefix = 'bookmark_';


  static Future<void> saveBookmark(String bookId, String chapterId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('$_bookmarkPrefix$bookId', chapterId);
  }


  static Future<String?> getBookmark(String bookId) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('$_bookmarkPrefix$bookId');
  }


  static Future<void> removeBookmark(String bookId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('$_bookmarkPrefix$bookId');
  }
}
