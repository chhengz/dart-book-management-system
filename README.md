# Book Management System

A console-based book management system built in Dart using Object-Oriented Programming (OOP) principles. The application allows users to manage a library of books, including adding, viewing, updating, deleting, borrowing, and returning books. Data is persistently stored in a JSON file.

## Features
- Add a new book with a unique ID, title, author, and publication year.
- View all books in the library.
- Update book details (title, author, publication year, or borrowed status).
- Delete a book by ID.
- Borrow or return a book by updating its borrowed status.
- Persistent storage of book data in `books.json`.
- Duplicate ID checking when adding a book, performed immediately after ID input.

## Project Structure
```
book_management_system/
├── bin/
│   └── library_app.dart    # Main application entry point
├── lib/
│   ├── book.dart           # Book class for book data and JSON serialization
│   └── library.dart        # Library class for managing books and file I/O
├── books.json              # Generated file for storing book data
├── pubspec.yaml           # Project configuration and dependencies
└── README.md              # Project documentation
```

## Requirements
- Dart SDK (version 2.12.0 or higher, <3.0.0)
- A terminal or command-line interface

## Setup Instructions
1. **Install Dart SDK**:
   - Download and install the Dart SDK from [dart.dev](https://dart.dev/get-dart).
   - Verify installation with `dart --version`.

2. **Clone or Create the Project**:
   - Create a new directory (e.g., `book_management_system`).
   - Add the provided files (`bin/library_app.dart`, `lib/book.dart`, `lib/library.dart`, `pubspec.yaml`) to their respective directories.
   - Alternatively, clone the repository if hosted.

3. **Install Dependencies**:
   - Navigate to the project root directory in a terminal.
   - Run `dart pub get` to fetch standard library dependencies (no external packages required).

4. **Run the Application**:
   - Run `dart run bin/library_app.dart` to start the console application.

## Usage
1. Launch the application using `dart run bin/library_app.dart`.
2. The main menu displays the following options:
   - **1. Add Book**: Enter a unique book ID, title, author, and publication year. The system checks for duplicate IDs immediately after ID input.
   - **2. View All Books**: Display all books in the library.
   - **3. Update Book**: Update title, author, year, or borrowed status for a book by ID.
   - **4. Delete Book**: Remove a book by ID.
   - **5. Borrow Book**: Mark a book as borrowed by ID.
   - **6. Return Book**: Mark a book as returned by ID.
   - **7. Exit**: Close the application.
3. Follow the prompts to enter required data. Invalid inputs (e.g., non-numeric year) are handled with error messages.
4. Book data is automatically saved to `books.json` after adding, updating, or deleting books.

## Example Interaction
```
=== Book Management System ===
1. Add Book
2. View All Books
3. Update Book
4. Delete Book
5. Borrow Book
6. Return Book
7. Exit
Select an option: 1
Enter Book ID: 1
Enter Title: The Great Gatsby
Enter Author: F. Scott Fitzgerald
Enter Publication Year: 1925
Book added successfully!

Select an option: 1
Enter Book ID: 1
Book with ID 1 already exists!
```

## Notes
- The application uses OOP with a `Book` class for book data and a `Library` class for managing the collection and file operations.
- Data is stored in `books.json` in the project root directory.
- The system prevents duplicate book IDs and validates inputs for publication year.
- No external dependencies are required beyond the Dart standard library.

## Contributing
Feel free to fork the project and submit pull requests for improvements or bug fixes.

## License
This project is unlicensed and provided as-is for educational purposes.