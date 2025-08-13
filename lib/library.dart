import 'dart:convert';
import 'dart:io';
import 'book.dart';

class Library {
  List<Book> books = [];
  final String filePath = 'books.json';

  Library() {
    _loadBooks();
  }

  // Load books from file
  void _loadBooks() {
    try {
      final file = File(filePath);
      if (file.existsSync()) {
        final contents = file.readAsStringSync();
        final List<dynamic> jsonData = jsonDecode(contents);
        books = jsonData.map((json) => Book.fromJson(json)).toList();
      }
    } catch (e) {
      print('Error loading books: $e');
    }
  }

  // Save books to file
  void _saveBooks() {
    try {
      final file = File(filePath);
      final jsonData = books.map((book) => book.toJson()).toList();
      file.writeAsStringSync(jsonEncode(jsonData));
    } catch (e) {
      print('Error saving books: $e');
    }
  }

  // Add a new book
  void addBook(Book book) {
    if (books.any((b) => b.id == book.id)) {
      print('Book with ID ${book.id} already exists!');
      return;
    }
    books.add(book);
    _saveBooks();
    print('Book added successfully!');
  }

  // View all books
  void viewBooks() {
    if (books.isEmpty) {
      print('No books in the library.');
      return;
    }
    for (var book in books) {
      print(book);
    }
  }

  // Update a book
  void updateBook(String id, {String? title, String? author, int? year, bool? isBorrowed}) {
    final book = books.firstWhere((b) => b.id == id, orElse: () => Book(id: '', title: '', author: '', year: 0));
    if (book.id.isEmpty) {
      print('Book with ID $id not found!');
      return;
    }
    if (title != null) book.title = title;
    if (author != null) book.author = author;
    if (year != null) book.year = year;
    if (isBorrowed != null) book.isBorrowed = isBorrowed;
    _saveBooks();
    print('Book updated successfully!');
  }

  // Delete a book
  void deleteBook(String id) {
    final bookCount = books.length;
    books.removeWhere((book) => book.id == id);
    if (books.length < bookCount) {
      _saveBooks();
      print('Book deleted successfully!');
    } else {
      print('Book with ID $id not found!');
    }
  }

  // Borrow a book
  void borrowBook(String id) {
    updateBook(id, isBorrowed: true);
  }

  // Return a book
  void returnBook(String id) {
    updateBook(id, isBorrowed: false);
  }
}