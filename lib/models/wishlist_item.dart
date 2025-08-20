import 'package:hamrobookpasal/models/book.dart';

class WishlistItem {
  final Book book;
  final DateTime addedDate;

  WishlistItem({required this.book, required this.addedDate});

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is WishlistItem &&
          runtimeType == other.runtimeType &&
          book.id == other.book.id;

  @override
  int get hashCode => book.id.hashCode;
}
