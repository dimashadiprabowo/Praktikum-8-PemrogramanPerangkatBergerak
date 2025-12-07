import 'package:flutter/material.dart';
import 'api_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Integrasi API Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const ApiPage(),
    );
  }
}

class ApiPage extends StatefulWidget {
  const ApiPage({super.key});

  @override
  State<ApiPage> createState() => _ApiPageState();
}

class _ApiPageState extends State<ApiPage> {
  final ApiService apiService = ApiService();
  late Future<Map<String, dynamic>> bookData;

  @override
  void initState() {
    super.initState();
    bookData = apiService.fetchBookData(); // Mengambil data buku dari API
  }

  void _refreshData() {
    setState(() {
      bookData = apiService.fetchBookData(); // Refresh data buku
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Integrasi API Demo'),
        actions: [
          IconButton(onPressed: _refreshData, icon: const Icon(Icons.refresh)),
        ],
      ),
      body: FutureBuilder<Map<String, dynamic>>(
        future: bookData,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No data available'));
          } else {
            final data = snapshot.data!;
            final title = data['title'] ?? 'No Title';
            // Mengakses penulis
            final author = data['authors'] != null && data['authors'].isNotEmpty
                ? data['authors'][0]['name'] ?? 'No Author'
                : 'No Author';
            final description = data['description'] ?? 'No Description';

            return Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Title: $title', style: TextStyle(fontSize: 24)),
                  Text('Author: $author', style: TextStyle(fontSize: 20)),
                  SizedBox(height: 10),
                  Text(
                    'Description: $description',
                    style: TextStyle(fontSize: 16),
                  ),
                ],
              ),
            );
          }
        },
      ),
    );
  }
}
