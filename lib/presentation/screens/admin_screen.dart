import 'package:flutter/material.dart';
import '../../data/repositories/book_repository.dart';
import '../../data/models/book_model.dart'; // Add this import
import '../widgets/admin/add_book_dialog.dart';
import '../widgets/book/book_list_item.dart';
import '../widgets/book/book_details_sheet.dart';

class AdminScreen extends StatelessWidget {
  final BookRepository bookRepository;

  const AdminScreen({Key? key, required this.bookRepository}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final books = bookRepository.getBooks();

    return Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Admin Panel',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Manage your digital library',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[600],
            ),
          ),
          SizedBox(height: 32),

          // Admin Stats
          _buildAdminStats(),
          SizedBox(height: 32),

          // Quick Actions
          _buildQuickActions(context),
          SizedBox(height: 32),

          // Recent Uploads
          Expanded(
            child: _buildBookList('Recently Added', books, context),
          ),
        ],
      ),
    );
  }

  Widget _buildAdminStats() {
    return Row(
      children: [
        Expanded(
          child: _buildStatCard('Total Books', bookRepository.totalBooks.toString(), Icons.book),
        ),
        SizedBox(width: 16),
        Expanded(
          child: _buildStatCard('Favorites', bookRepository.favouriteBooksCount.toString(), Icons.favorite),
        ),
      ],
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(icon, size: 32, color: Colors.deepPurple),
            SizedBox(height: 8),
            Text(
              value,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            Text(
              title,
              style: TextStyle(
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Quick Actions',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _buildActionButton(
                'Upload Book', 
                Icons.add, 
                () => _showAddBookDialog(context),
              ),
            ),
            SizedBox(width: 16),
            Expanded(
              child: _buildActionButton('Manage Users', Icons.people, () {}),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildActionButton(String text, IconData icon, VoidCallback onPressed) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon),
      label: Text(text),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 2,
        padding: EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  Widget _buildBookList(String title, List<Book> books, BuildContext context) { // Fixed type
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
        Expanded(
          child: ListView.builder(
            itemCount: books.length,
            itemBuilder: (context, index) {
              final book = books[index];
              return BookListItem(
                book: book,
                onTap: () => _showBookDetails(book, context),
                onToggleFavourite: () => _toggleFavourite(book.id, context),
              );
            },
          ),
        ),
      ],
    );
  }

  void _showAddBookDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AddBookDialog(
        onAddBook: (newBook) {
          bookRepository.addBook(newBook);
        },
      ),
    );
  }

  void _showBookDetails(Book book, BuildContext context) { // Fixed parameter type
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => BookDetailsSheet(
        book: book,
        onToggleFavourite: (bookId) => _toggleFavourite(bookId, context),
      ),
    );
  }

  void _toggleFavourite(String bookId, BuildContext context) {
    bookRepository.toggleFavourite(bookId);
    
    final book = bookRepository.getBooks().firstWhere((b) => b.id == bookId);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(book.isFavourite ? 'Added to favorites ♥' : 'Removed from favorites'),
        duration: Duration(seconds: 1),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}