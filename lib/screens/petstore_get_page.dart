import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class PetstoreGetPage extends StatefulWidget {
  const PetstoreGetPage({super.key});

  @override
  State<PetstoreGetPage> createState() => _PetstoreGetPageState();
}

class _PetstoreGetPageState extends State<PetstoreGetPage> {
  List pets = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchPets();
  }

  // ================= GET REQUEST =================
  Future<void> fetchPets() async {
    final url = Uri.parse(
      'https://petstore.swagger.io/v2/pet/findByStatus?status=available',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      setState(() {
        pets = json.decode(response.body);
        isLoading = false;
      });
    } else {
      throw Exception('Failed to load pets');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Petstore API (GET)'),
        backgroundColor: Colors.black,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: pets.length,
              itemBuilder: (context, index) {
                final pet = pets[index];
                final name = pet['name'] ?? 'No name';
                final id = pet['id'] ?? 0;
                final status = pet['status'] ?? 'unknown';

                return Card(
                  margin: const EdgeInsets.all(10),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.black,
                      child: Text(
                        id.toString(),
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                    title: Text(name),
                    subtitle: Text('Status: $status'),
                  ),
                );
              },
            ),
    );
  }
}
