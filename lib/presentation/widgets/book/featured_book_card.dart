import 'package:flutter/material.dart';
import '../../../data/models/book_model.dart';
import 'book_card.dart'; // Add this import

class FeaturedBookCard extends StatelessWidget {
  final Book book;
  final VoidCallback onTap;
  final VoidCallback onToggleFavourite;

  const FeaturedBookCard({
    Key? key,
    required this.book,
    required this.onTap,
    required this.onToggleFavourite,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 180,
      margin: EdgeInsets.only(right: 16),
      child: BookCard( // Now this will work
        book: book,
        onTap: onTap,
        onToggleFavourite: onToggleFavourite,
      ),
    );
  }
}