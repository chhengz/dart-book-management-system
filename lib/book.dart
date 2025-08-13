import 'dart:convert';

class Book {
  String id;
  String title;
  String author;
  int year;
  bool isBorrowed;

  Book({
    required this.id,
    required this.title,
    required this.author,
    required this.year,
    this.isBorrowed = false,
  });

  // Convert Book to JSON
  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'author': author,
        'year': year,
        'isBorrowed': isBorrowed,
      };

  // Create Book from JSON
  factory Book.fromJson(Map<String, dynamic> json) => Book(
        id: json['id'],
        title: json['title'],
        author: json['author'],
        year: json['year'],
        isBorrowed: json['isBorrowed'],
      );

  @override
  String toString() {
    return 'ID: $id, Title: $title, Author: $author, Year: $year, Borrowed: $isBorrowed';
  }
}