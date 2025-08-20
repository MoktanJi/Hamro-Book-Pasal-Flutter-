import 'package:flutter/material.dart';
import 'package:hamrobookpasal/models/book.dart';
import 'package:hamrobookpasal/services/book_service.dart';
import 'package:hamrobookpasal/widgets/book_card.dart';

class FeaturedBooksSection extends StatelessWidget {
  const FeaturedBooksSection({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Book> featuredBooks = BookService.getFeaturedBooks();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Text(
            'Featured Books',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
        ),
        SizedBox(
          height: 280,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: featuredBooks.length,
            itemBuilder: (context, index) {
              final book = featuredBooks[index];
              return BookCard(
                book: book,
                onTap: () {
                  // TODO: Navigate to book detail screen
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
