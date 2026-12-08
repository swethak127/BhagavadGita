import 'package:shared_preferences/shared_preferences.dart';

class BookmarkService {
  static const String bookmarkKey = "bookmarked_verses";

  Future<List<String>> getBookmarks() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(bookmarkKey) ?? [];
  }

  Future<void> addBookmark(int chapter, int verse) async {
    final prefs = await SharedPreferences.getInstance();

    final bookmarks = prefs.getStringList(bookmarkKey) ?? [];

    final key = "$chapter:$verse";

    if (!bookmarks.contains(key)) {
      bookmarks.add(key);
    }

    await prefs.setStringList(bookmarkKey, bookmarks);
  }

  Future<void> removeBookmark(int chapter, int verse) async {
    final prefs = await SharedPreferences.getInstance();

    final bookmarks = prefs.getStringList(bookmarkKey) ?? [];

    bookmarks.remove("$chapter:$verse");

    await prefs.setStringList(bookmarkKey, bookmarks);
  }

  Future<bool> isBookmarked(int chapter, int verse) async {
    final prefs = await SharedPreferences.getInstance();

    final bookmarks = prefs.getStringList(bookmarkKey) ?? [];

    return bookmarks.contains("$chapter:$verse");
  }
}
