import 'dart:io';
import 'package:library_app/book.dart';
import 'package:library_app/library.dart';

void main() {
  final library = Library();
  while (true) {
    print('\n=== Book Management System ===');
    print('1. Add Book');
    print('2. View All Books');
    print('3. Update Book');
    print('4. Delete Book');
    print('5. Borrow Book');
    print('6. Return Book');
    print('7. Exit');
    stdout.write('Select an option: ');
    
    String? choice = stdin.readLineSync();
    switch (choice) {
      case '1':
        stdout.write('Enter Book ID: '); String? id = stdin.readLineSync();
        
        if (id != null && id.isNotEmpty) {
          // Check if book ID already exists
          if (library.books.any((b) => b.id == id)) {
            print('Book with ID $id already exists!');
            break;
          }
          stdout.write('Enter Title: '); String? title = stdin.readLineSync();
          stdout.write('Enter Author: '); String? author = stdin.readLineSync();
          stdout.write('Enter Publication Year: '); String? yearInput = stdin.readLineSync();
          
          if (title != null && author != null && yearInput != null) {
            try {
              final year = int.parse(yearInput);
              library.addBook(Book(id: id, title: title, author: author, year: year));
            } catch (e) {
              print('Invalid year format!');
            }
          } else {
            print('All fields are required!');
          }
        } else {
          print('Book ID is required!');
        }
        break;

      case '2':
        library.viewBooks();
        break;

      case '3':
        stdout.write('Enter Book ID to update: '); String? id = stdin.readLineSync();
        if (id != null) {
          stdout.write('Enter new Title (leave blank to keep unchanged): '); String? title = stdin.readLineSync();
          stdout.write('Enter new Author (leave blank to keep unchanged): '); String? author = stdin.readLineSync();
          stdout.write('Enter new Publication Year (leave blank to keep unchanged): '); String? yearInput = stdin.readLineSync();
          
          int? year;
          if (yearInput != null && yearInput.isNotEmpty) {
            try {
              year = int.parse(yearInput);
            } catch (e) {
              print('Invalid year format!');
              break;
            }
          }
          library.updateBook(
            id,
            title: title?.isNotEmpty == true ? title : null,
            author: author?.isNotEmpty == true ? author : null,
            year: year,
          );
        }
        break;

      case '4':
        stdout.write('Enter Book ID to delete: ');
        String? id = stdin.readLineSync();
        if (id != null) {
          library.deleteBook(id);
        }
        break;

      case '5':
        stdout.write('Enter Book ID to borrow: ');
        String? id = stdin.readLineSync();
        if (id != null) {
          library.borrowBook(id);
        }
        break;

      case '6':
        stdout.write('Enter Book ID to return: ');
        String? id = stdin.readLineSync();
        if (id != null) {
          library.returnBook(id);
        }
        break;

      case '7':
        print('Exiting...');
        exit(0);

      default:
        print('Invalid option! Please try again.');
    }
  }
}