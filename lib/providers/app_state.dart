import 'package:flutter/foundation.dart';
import 'package:hamrobookpasal/models/cart_item.dart';
import 'package:hamrobookpasal/models/wishlist_item.dart';

class AppState with ChangeNotifier {
  final List<WishlistItem> _wishlist = [];
  final List<CartItem> _cart = [];

  List<WishlistItem> get wishlist => List.unmodifiable(_wishlist);
  List<CartItem> get cart => List.unmodifiable(_cart);

  int get wishlistCount => _wishlist.length;
  int get cartCount => _cart.fold(0, (sum, item) => sum + item.quantity);

  double get cartTotal =>
      _cart.fold(0, (sum, item) => sum + (item.book.price * item.quantity));

  bool isInWishlist(String bookId) {
    return _wishlist.any((item) => item.book.id == bookId);
  }

  void addToWishlist(WishlistItem item) {
    if (!_wishlist.any(
      (wishlistItem) => wishlistItem.book.id == item.book.id,
    )) {
      _wishlist.add(item);
      notifyListeners();
    }
  }

  void removeFromWishlist(String bookId) {
    _wishlist.removeWhere((item) => item.book.id == bookId);
    notifyListeners();
  }

  void toggleWishlist(WishlistItem item) {
    if (isInWishlist(item.book.id)) {
      removeFromWishlist(item.book.id);
    } else {
      addToWishlist(item);
    }
  }

  void addToCart(CartItem item) {
    final existingItemIndex = _cart.indexWhere(
      (cartItem) => cartItem.book.id == item.book.id,
    );

    if (existingItemIndex != -1) {
      _cart[existingItemIndex].quantity += item.quantity;
    } else {
      _cart.add(item);
    }
    notifyListeners();
  }

  void removeFromCart(String bookId) {
    _cart.removeWhere((item) => item.book.id == bookId);
    notifyListeners();
  }

  void updateCartQuantity(String bookId, int quantity) {
    final itemIndex = _cart.indexWhere((item) => item.book.id == bookId);
    if (itemIndex != -1) {
      if (quantity <= 0) {
        _cart.removeAt(itemIndex);
      } else {
        _cart[itemIndex].quantity = quantity;
      }
      notifyListeners();
    }
  }

  void clearCart() {
    _cart.clear();
    notifyListeners();
  }
}
