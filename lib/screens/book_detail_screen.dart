import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/book.dart';
import '../providers/book_provider.dart';

class BookDetailScreen extends StatelessWidget {
  final Book book;
  const BookDetailScreen({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    return Consumer<BookProvider>(
      builder: (context, provider, child) {
        final isFav = provider.isFavorite(book);
        return Scaffold(
          appBar: AppBar(
            title: Text(book.title),
            actions: [
              IconButton(
                icon: Icon(isFav ? Icons.favorite : Icons.favorite_border, color: Colors.red),
                onPressed: () => provider.toggleFavorite(book),
              )
            ],
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: book.coverUrl.isNotEmpty
                      ? Image.network(book.coverUrl, height: 260)
                      : Container(height: 260, color: Colors.grey, child: const Icon(Icons.book, size: 80)),
                ),
                const SizedBox(height: 16),
                Text(book.title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text('Author: ${book.author}', style: const TextStyle(fontSize: 18)),
                const SizedBox(height: 8),
                Text('Category: ${book.category}', style: const TextStyle(fontSize: 16)),
                const SizedBox(height: 16),
                Text(book.description, style: const TextStyle(fontSize: 16)),
              ],
            ),
          ),
        );
      },
    );
  }
}
