import 'package:flutter/material.dart';
import '../../data/repositories/book_repository.dart';
import '../../data/models/book_model.dart'; // Add this import
import '../widgets/book/book_list_item.dart';
import '../widgets/book/book_details_sheet.dart';

class FavoritesScreen extends StatefulWidget {
  final BookRepository bookRepository;

  const FavoritesScreen({Key? key, required this.bookRepository}) : super(key: key);

  @override
  _FavoritesScreenState createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  @override
  Widget build(BuildContext context) {
    final favouriteBooks = widget.bookRepository.getFavouriteBooks();

    if (favouriteBooks.isEmpty) {
      return _buildEmptyFavorites();
    }

    return Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'My Favorites',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Your cherished collection',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[600],
            ),
          ),
          SizedBox(height: 24),
          Expanded(
            child: ListView.builder(
              itemCount: favouriteBooks.length,
              itemBuilder: (context, index) {
                final book = favouriteBooks[index];
                return BookListItem(
                  book: book,
                  onTap: () => _showBookDetails(book),
                  onToggleFavourite: () => _toggleFavourite(book.id),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyFavorites() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.favorite_border, size: 80, color: Colors.grey[300]),
          SizedBox(height: 16),
          Text(
            'No favorites yet',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.grey[500],
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Start adding books to your favorites!',
            style: TextStyle(
              color: Colors.grey[400],
            ),
          ),
          SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () {
              // Navigate to discover screen
              // You can implement navigation logic here
            },
            icon: Icon(Icons.explore),
            label: Text('Discover Books'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.deepPurple,
              foregroundColor: Colors.white,
              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            ),
          ),
        ],
      ),
    );
  }

  void _showBookDetails(Book book) { // Fixed parameter type
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => BookDetailsSheet(
        book: book,
        onToggleFavourite: _toggleFavourite,
      ),
    );
  }

  void _toggleFavourite(String bookId) {
    setState(() {
      widget.bookRepository.toggleFavourite(bookId);
    });
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Removed from favorites'),
        duration: Duration(seconds: 1),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}