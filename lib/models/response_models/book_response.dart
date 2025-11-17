class BookResponse {
  final List<dynamic> docs;

  BookResponse({required this.docs});

  factory BookResponse.fromJson(Map<String, dynamic> json) {
    return BookResponse(docs: json['docs'] ?? []);
  }
}
