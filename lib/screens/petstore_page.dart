import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class PetstorePage extends StatefulWidget {
  const PetstorePage({super.key});

  @override
  State<PetstorePage> createState() => _PetstorePageState();
}

class _PetstorePageState extends State<PetstorePage> {
  List pets = [];

  Future<void> fetchPets() async {
    final response = await http.get(
      Uri.parse('https://petstore.swagger.io/v2/pet/findByStatus?status=available'),
    );

    if (response.statusCode == 200) {
      setState(() {
        pets = json.decode(response.body);
      });
    }
  }

  @override
  void initState() {
    super.initState();
    fetchPets();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Petstore API (GET)')),
      body: pets.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: pets.length,
              itemBuilder: (context, index) {
                final pet = pets[index];
                return ListTile(
                  title: Text(pet['name'] ?? 'No name'),
                  subtitle: Text('Status: ${pet['status']}'),
                );
              },
            ),
    );
  }
}
  