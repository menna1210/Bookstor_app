class Book {
  final String id;
  final String title;
  final String author;
  final String category;
  final String description;
  final String coverUrl;

  Book({
    required this.id,
    required this.title,
    required this.author,
    required this.category,
    required this.description,
    required this.coverUrl,
  });

  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      id: (json['id'] ?? json['key'] ?? '').toString(),
      title: (json['title'] ?? '').toString(),
      author: (json['author'] ?? json['author_name'] is List ? (json['author_name']?.first ?? '') : '')?.toString() ?? 'Unknown',
      category: (json['category'] ?? json['subject'] is List ? (json['subject']?.first ?? '') : '')?.toString() ?? 'General',
      description: (json['description'] ??
              (json['first_sentence'] is String ? json['first_sentence'] : (json['first_sentence'] is Map ? json['first_sentence']['value'] : null)) ??
              json['subtitle'] ??
              '')
          .toString(),
      coverUrl: (json['coverUrl'] ?? json['cover_i'] != null ? 'https://covers.openlibrary.org/b/id/${json['cover_i']}-L.jpg' : (json['isbn'] is List ? 'https://covers.openlibrary.org/b/isbn/${json['isbn'][0]}-L.jpg' : '')) ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'author': author,
        'category': category,
        'description': description,
        'coverUrl': coverUrl,
      };
}
