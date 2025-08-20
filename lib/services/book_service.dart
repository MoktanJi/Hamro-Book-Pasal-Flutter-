import 'package:hamrobookpasal/models/book.dart';

class BookService {
  BookService._();

  static List<Book> getFeaturedBooks() => [
    Book(
      id: '1',
      title: 'The Psychology of Money',
      author: 'Morgan Housel',
      description:
          'Timeless lessons on wealth, greed, and happiness. Doing well with money isn’t necessarily about what you know. It’s about how you behave. And behavior is hard to teach, even to really smart people.',
      price: 12.99,
      originalPrice: 16.99,
      imageUrl:
          'https://images.unsplash.com/photo-1544947950-fa07a98d237f?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80',
      rating: 4.7,
      reviewCount: 2356,
      categories: ['Business', 'Psychology', 'Self-Help'],
      pages: 256,
      publisher: 'Harriman House',
      publishedDate: DateTime(2020, 9, 8),
      language: 'English',
      isFeatured: true,
    ),
    Book(
      id: '2',
      title: 'Atomic Habits',
      author: 'James Clear',
      description:
          'Tiny Changes, Remarkable Results: An Easy & Proven Way to Build Good Habits & Break Bad Ones.',
      price: 11.49,
      originalPrice: 14.99,
      imageUrl:
          'https://images.unsplash.com/photo-1558901357-ca41e027e43a?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80',
      rating: 4.8,
      reviewCount: 18945,
      categories: ['Self-Help', 'Personal Development'],
      pages: 320,
      publisher: 'Avery',
      publishedDate: DateTime(2018, 10, 16),
      language: 'English',
      isFeatured: true,
    ),
    Book(
      id: '3',
      title: 'The Midnight Library',
      author: 'Matt Haig',
      description:
          'Between life and death there is a library, and within that library, the shelves go on forever. Every book provides a chance to try another life you could have lived.',
      price: 13.99,
      imageUrl:
          'https://images.unsplash.com/photo-1532012197267-da84d127e765?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80',
      rating: 4.6,
      reviewCount: 8923,
      categories: ['Fiction', 'Fantasy'],
      pages: 304,
      publisher: 'Canongate Books',
      publishedDate: DateTime(2020, 8, 13),
      language: 'English',
      isFeatured: true,
    ),
  ];

  static List<Book> getPopularBooks() => [
    Book(
      id: '4',
      title: 'The Alchemist',
      author: 'Paulo Coelho',
      description:
          'A special 25th anniversary edition of the extraordinary international bestseller, including a new Foreword by Paulo Coelho.',
      price: 10.99,
      imageUrl:
          'https://images.unsplash.com/photo-1541963463532-d68292c34b19?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80',
      rating: 4.5,
      reviewCount: 65432,
      categories: ['Fiction', 'Adventure'],
      pages: 208,
      publisher: 'HarperOne',
      publishedDate: DateTime(1993, 4, 25),
      language: 'English',
    ),
    Book(
      id: '5',
      title: 'Educated',
      author: 'Tara Westover',
      description:
          'A memoir about a young girl who, kept out of school, leaves her survivalist family and goes on to earn a PhD from Cambridge University.',
      price: 14.25,
      imageUrl:
          'https://m.media-amazon.com/images/I/41GE5-l2ptL._SY445_SX342_.jpghttps://images.unsplash.com/photo-1531072901881-d644216d4bf5?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80',
      rating: 4.7,
      reviewCount: 28765,
      categories: ['Memoir', 'Autobiography'],
      pages: 352,
      publisher: 'Random House',
      publishedDate: DateTime(2018, 2, 20),
      language: 'English',
    ),
  ];

  static List<String> getCategories() => [
    'Fiction',
    'Non-Fiction',
    'Business',
    'Self-Help',
    'Biography',
    'History',
    'Science',
    'Technology',
    'Children',
    'Romance',
    'Mystery',
    'Fantasy',
  ];
}
