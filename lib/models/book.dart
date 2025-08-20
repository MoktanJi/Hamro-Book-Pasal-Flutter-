class Book {
  final String id;
  final String title;
  final String author;
  final String description;
  final double price;
  final double? originalPrice;
  final String imageUrl;
  final double rating;
  final int reviewCount;
  final List<String> categories;
  final int pages;
  final String publisher;
  final DateTime publishedDate;
  final String language;
  final bool isFeatured;

  Book({
    required this.id,
    required this.title,
    required this.author,
    required this.description,
    required this.price,
    this.originalPrice,
    required this.imageUrl,
    this.rating = 0.0,
    this.reviewCount = 0,
    required this.categories,
    required this.pages,
    required this.publisher,
    required this.publishedDate,
    required this.language,
    this.isFeatured = false,
  });

  bool get isOnSale => originalPrice != null && originalPrice! > price;

  double? get discountPercentage {
    if (originalPrice == null) return null;
    return ((originalPrice! - price) / originalPrice!) * 100;
  }
}
