import 'package:flutter/material.dart';
import 'package:hamrobookpasal/models/book.dart';
import 'package:hamrobookpasal/models/cart_item.dart';
import 'package:hamrobookpasal/models/wishlist_item.dart';
import 'package:hamrobookpasal/providers/app_state.dart';
import 'package:provider/provider.dart';

class ActionButtons extends StatelessWidget {
  final Book book;

  const ActionButtons({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);
    final isInWishlist = appState.isInWishlist(book.id);

    return Row(
      children: [
        Expanded(
          flex: 2,
          child: ElevatedButton.icon(
            icon: const Icon(Icons.shopping_cart),
            label: const Text('Add to Cart'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.primary,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onPressed: () {
              appState.addToCart(CartItem(book: book));
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Added ${book.title} to cart'),
                  duration: const Duration(seconds: 2),
                ),
              );
            },
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          flex: 1,
          child: IconButton(
            icon: Icon(
              isInWishlist ? Icons.favorite : Icons.favorite_border,
              color: isInWishlist ? Colors.red : null,
            ),
            style: IconButton.styleFrom(
              backgroundColor: Colors.grey[100],
              padding: const EdgeInsets.all(16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onPressed: () {
              appState.toggleWishlist(
                WishlistItem(book: book, addedDate: DateTime.now()),
              );
            },
          ),
        ),
      ],
    );
  }
}
