import 'package:dio/dio.dart';
import '../models/book.dart';
import 'dio_client.dart';

class BookService {
  Future<List<Book>> fetchBooks(String query) async {
    try {
      final response = await DioClient.dio.get(
        'https://openlibrary.org/search.json',
        queryParameters: {'q': query},
      );

      final data = response.data;
      final docs = (data['docs'] as List?) ?? [];

      return docs.map<Book>((doc) {
        
        String coverUrl = '';
        if (doc['cover_i'] != null) {
          coverUrl = 'https://covers.openlibrary.org/b/id/${doc['cover_i']}-L.jpg';
        } else if (doc['isbn'] is List && (doc['isbn'] as List).isNotEmpty) {
          coverUrl = 'https://covers.openlibrary.org/b/isbn/${doc['isbn'][0]}-L.jpg';
        }

        
        String author = 'Unknown Author';
        if (doc['author_name'] is List && (doc['author_name'] as List).isNotEmpty) {
          author = doc['author_name'][0].toString();
        }

     
        String category = 'General';
        if (doc['subject'] is List && (doc['subject'] as List).isNotEmpty) {
          category = doc['subject'][0].toString();
        }

  
        String description = 'No description available.';
        if (doc['first_sentence'] != null) {
          if (doc['first_sentence'] is String) {
            description = doc['first_sentence'];
          } else if (doc['first_sentence'] is Map && doc['first_sentence']['value'] != null) {
            description = doc['first_sentence']['value'];
          }
        } else if (doc['subtitle'] != null) {
          description = doc['subtitle'].toString();
        }

        // id/key
        String id = '';
        if (doc['key'] != null) {
          id = doc['key'].toString();
        } else if (doc['cover_edition_key'] != null) {
          id = doc['cover_edition_key'].toString();
        } else if (doc['isbn'] is List && (doc['isbn'] as List).isNotEmpty) {
          id = (doc['isbn'][0]).toString();
        } else {
          id = (doc['title'] ?? '').toString();
        }

        return Book(
          id: id,
          title: (doc['title'] ?? 'Unknown Title').toString(),
          author: author,
          category: category,
          description: description,
          coverUrl: coverUrl,
        );
      }).toList();
    } on DioException catch (e) {
      print('DioException: ${e.message}');
      return [];
    } catch (e) {
      print('Parsing/Other Error: $e');
      return [];
    }
  }
}
