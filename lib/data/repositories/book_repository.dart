import '../models/book_model.dart';

class BookRepository {
  final List<Book> _books = [
    Book(
      id: '1',
      title: 'The Midnight Library',
      author: 'Matt Haig',
      coverUrl: '📚',
      summary: 'Between life and death there is a library, and within that library, the shelves go on forever. Every book provides a chance to try another life you could have lived.',
      category: 'Fiction',
      rating: 4.5,
    ),
    Book(
      id: '2',
      title: 'Atomic Habits',
      author: 'James Clear',
      coverUrl: '📖',
      summary: 'Tiny Changes, Remarkable Results. An easy & proven way to build good habits & break bad ones.',
      category: 'Self-Help',
      rating: 4.8,
    ),
    Book(
      id: '3',
      title: 'Dune',
      author: 'Frank Herbert',
      coverUrl: '🌌',
      summary: 'Set in the distant future amidst a feudal interstellar society in which various noble houses control planetary fiefs.',
      category: 'Sci-Fi',
      rating: 4.7,
    ),
    Book(
      id: '4',
      title: 'The Silent Patient',
      author: 'Alex Michaelides',
      coverUrl: '🎭',
      summary: 'Alicia Berenson\'s life is seemingly perfect. Until one day her husband returns home and she shoots him five times in the face.',
      category: 'Thriller',
      rating: 4.4,
    ),
  ];

  List<Book> getBooks() => List.from(_books);
  
  List<Book> getFavouriteBooks() => _books.where((book) => book.isFavourite).toList();
  
  void toggleFavourite(String bookId) {
    final book = _books.firstWhere((b) => b.id == bookId);
    book.isFavourite = !book.isFavourite;
  }
  
  void addBook(Book newBook) {
    _books.add(newBook);
  }
  
  int get totalBooks => _books.length;
  int get favouriteBooksCount => _books.where((book) => book.isFavourite).length;
}