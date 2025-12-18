import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class PetstorePostPage extends StatefulWidget {
  const PetstorePostPage({super.key});

  @override
  State<PetstorePostPage> createState() => _PetstorePostPageState();
}

class _PetstorePostPageState extends State<PetstorePostPage> {
  final TextEditingController nameController = TextEditingController();
  bool isLoading = false;

  // ================= POST REQUEST =================
  Future<void> createPet() async {
    setState(() {
      isLoading = true;
    });

    final url = Uri.parse('https://petstore.swagger.io/v2/pet');

    final body = {
      "id": DateTime.now().millisecondsSinceEpoch,
      "name": nameController.text,
      "status": "available"
    };

    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: json.encode(body),
    );

    setState(() {
      isLoading = false;
    });

    if (response.statusCode == 200 || response.statusCode == 201) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Pet created successfully')),
      );
      nameController.clear();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Failed to create pet')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('POST – Create Pet'),
        backgroundColor: Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'Pet name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: isLoading ? null : createPet,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                ),
                child: isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text('CREATE PET'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
