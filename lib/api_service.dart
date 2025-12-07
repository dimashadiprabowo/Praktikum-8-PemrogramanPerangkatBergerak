import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  // URL API Open Library untuk mengambil data buku berdasarkan ID
  final String apiUrl = 'https://openlibrary.org/works/OL66554W.json';  // Gantilah dengan ID buku yang sesuai

  // Mengambil data buku dari API
  Future<Map<String, dynamic>> fetchBookData() async {
    try {
      final response = await http.get(Uri.parse(apiUrl));

      // Memeriksa status response
      if (response.statusCode == 200) {
        return json.decode(response.body); // Parsing JSON menjadi Map
      } else {
        throw Exception('Gagal mengambil data');
      }
    } catch (e) {
      throw Exception('Terjadi kesalahan: $e');
    }
  }
}
