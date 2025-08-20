import 'package:flutter/material.dart';
import 'package:hamrobookpasal/models/book.dart';

class BookDetailAppBar extends StatelessWidget {
  final Book book;

  const BookDetailAppBar({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 300,
      stretch: true,
      flexibleSpace: FlexibleSpaceBar(
        background: Hero(
          tag: 'book-image-${book.id}',
          child: Image.network(
            book.imageUrl,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => Container(
              color: Colors.grey.shade300,
              child: const Icon(Icons.book, size: 80, color: Colors.grey),
            ),
          ),
        ),
      ),
      pinned: true,
      leading: IconButton(
        icon: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.black.withAlpha((0.5 * 255).round()),
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.arrow_back, color: Colors.white),
        ),
        onPressed: () => Navigator.of(context).pop(),
      ),
    );
  }
}
