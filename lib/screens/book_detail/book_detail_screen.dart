import 'package:flutter/material.dart';
import 'package:hamrobookpasal/models/book.dart';
import 'package:hamrobookpasal/screens/book_detail/components/book_detail_app_bar.dart';
import 'package:hamrobookpasal/screens/book_detail/components/book_info_section.dart';
import 'package:hamrobookpasal/screens/book_detail/components/action_buttons.dart';
import 'package:hamrobookpasal/screens/book_detail/components/description_section.dart';
import 'package:hamrobookpasal/screens/book_detail/components/details_section.dart';

class BookDetailScreen extends StatelessWidget {
  final Book book;

  const BookDetailScreen({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          BookDetailAppBar(book: book),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  BookInfoSection(book: book),
                  const SizedBox(height: 24),
                  ActionButtons(book: book),
                  const SizedBox(height: 24),
                  DescriptionSection(book: book),
                  const SizedBox(height: 24),
                  DetailsSection(book: book),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
