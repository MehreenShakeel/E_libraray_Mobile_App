import 'package:flutter/material.dart';
import '../../data/repositories/book_repository.dart';
import '../../data/models/book_model.dart';
import '../widgets/book/featured_book_card.dart';
import '../widgets/book/book_list_item.dart';
import '../widgets/book/book_details_sheet.dart';
import '../../core/constants/app_constants.dart';

class DiscoverScreen extends StatefulWidget {
  final BookRepository bookRepository;

  const DiscoverScreen({Key? key, required this.bookRepository}) : super(key: key);

  @override
  _DiscoverScreenState createState() => _DiscoverScreenState();
}

class _DiscoverScreenState extends State<DiscoverScreen> {
  @override
  Widget build(BuildContext context) {
    final books = widget.bookRepository.getBooks();

    return SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Text(
            'Discover Books',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Find your next favorite read',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[600],
            ),
          ),
          SizedBox(height: 24),

          // Categories
          _buildCategorySection(),
          SizedBox(height: 32),

          // Featured Books
          _buildFeaturedBooks(books),
          SizedBox(height: 32),

          // Popular Books
          _buildBookList('Popular Now', books),
        ],
      ),
    );
  }

  Widget _buildCategorySection() {
    return SizedBox(
      height: 50,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: AppConstants.categories.length,
        itemBuilder: (context, index) {
          return Container(
            margin: EdgeInsets.only(right: 12),
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: index == 0 ? Colors.deepPurple : Colors.white,
                foregroundColor: index == 0 ? Colors.white : Colors.black87,
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              child: Text(AppConstants.categories[index]),
            ),
          );
        },
      ),
    );
  }

  Widget _buildFeaturedBooks(List<Book> books) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Featured Today',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        SizedBox(height: 16),
        SizedBox(
          height: 280,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: books.length,
            itemBuilder: (context, index) {
              final book = books[index];
              return FeaturedBookCard(
                book: book,
                onTap: () => _showBookDetails(book),
                onToggleFavourite: () => _toggleFavourite(book.id),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildBookList(String title, List<Book> books) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        SizedBox(height: 16),
        ListView.builder(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemCount: books.length,
          itemBuilder: (context, index) {
            final book = books[index];
            return BookListItem(
              book: book,
              onTap: () => _showBookDetails(book),
              onToggleFavourite: () => _toggleFavourite(book.id),
            );
          },
        ),
      ],
    );
  }

  void _showBookDetails(Book book) {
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
    
    final book = widget.bookRepository.getBooks().firstWhere((b) => b.id == bookId);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(book.isFavourite ? 'Added to favorites ♥' : 'Removed from favorites'),
        duration: Duration(seconds: 1),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}