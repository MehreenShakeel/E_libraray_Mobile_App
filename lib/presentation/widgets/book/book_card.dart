import 'package:flutter/material.dart';
import '../../../data/models/book_model.dart';

class BookCard extends StatelessWidget {
  final Book book;
  final VoidCallback onTap;
  final VoidCallback onToggleFavourite;

  const BookCard({
    Key? key,
    required this.book,
    required this.onTap,
    required this.onToggleFavourite,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Book Cover
              Container(
                height: 120,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.deepPurple[50],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(
                    book.coverUrl,
                    style: TextStyle(fontSize: 40),
                  ),
                ),
              ),
              SizedBox(height: 12),
              
              // Book Title
              Text(
                book.title,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 4),
              
              // Author
              Text(
                book.author,
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 14,
                ),
              ),
              SizedBox(height: 8),
              
              // Rating and Favorite
              Row(
                children: [
                  Icon(Icons.star, color: Colors.amber, size: 16),
                  SizedBox(width: 4),
                  Text(
                    book.rating.toString(),
                    style: TextStyle(fontSize: 14),
                  ),
                  Spacer(),
                  IconButton(
                    icon: Icon(
                      book.isFavourite ? Icons.favorite : Icons.favorite_border,
                      color: book.isFavourite ? Colors.red : Colors.grey,
                      size: 20,
                    ),
                    onPressed: onToggleFavourite,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}